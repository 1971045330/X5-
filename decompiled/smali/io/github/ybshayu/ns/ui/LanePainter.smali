.class public final Lio/github/ybshayu/ns/ui/LanePainter;
.super Ljava/lang/Object;
.source "LanePainter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/LanePainter$G;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method public static draw(Landroid/graphics/Canvas;IFFFFI)V
    .locals 16

    .line 23
    move/from16 v0, p1

    new-instance v3, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 24
    move/from16 v1, p6

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 25
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 26
    new-instance v8, Lio/github/ybshayu/ns/ui/LanePainter$G;

    move-object v1, v8

    move-object/from16 v2, p0

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lio/github/ybshayu/ns/ui/LanePainter$G;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFFF)V

    .line 27
    if-ltz v0, :cond_0

    const/16 v1, 0x53

    if-le v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :cond_1
    const/high16 v5, 0x41300000    # 11.0f

    const/high16 v6, 0x41200000    # 10.0f

    const/high16 v7, 0x41600000    # 14.0f

    const-string v9, "\u516c\u4ea4"

    const/high16 v11, 0x41280000    # 10.5f

    const/high16 v12, 0x41a00000    # 20.0f

    const/high16 v14, 0x41ec0000    # 29.5f

    const/high16 v15, 0x40a00000    # 5.0f

    const v1, 0x409eb852    # 4.96f

    const/high16 v2, 0x40400000    # 3.0f

    const/4 v3, 0x0

    const/4 v4, 0x4

    const v10, 0x40c66666    # 6.2f

    const/4 v13, 0x6

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 605
    :pswitch_0
    new-array v0, v13, [F

    fill-array-data v0, :array_0

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 606
    new-array v0, v13, [F

    fill-array-data v0, :array_1

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 607
    new-array v0, v13, [F

    fill-array-data v0, :array_2

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 608
    new-array v0, v13, [F

    fill-array-data v0, :array_3

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    goto/16 :goto_0

    .line 599
    :pswitch_1
    new-array v0, v13, [F

    fill-array-data v0, :array_4

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 600
    new-array v0, v13, [F

    fill-array-data v0, :array_5

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 601
    new-array v0, v13, [F

    fill-array-data v0, :array_6

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 602
    new-array v0, v13, [F

    fill-array-data v0, :array_7

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 603
    goto/16 :goto_0

    .line 591
    :pswitch_2
    new-array v0, v4, [F

    fill-array-data v0, :array_8

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 592
    new-array v0, v13, [F

    fill-array-data v0, :array_9

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 593
    new-array v0, v13, [F

    fill-array-data v0, :array_a

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 594
    new-array v0, v13, [F

    fill-array-data v0, :array_b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 595
    new-array v0, v4, [F

    fill-array-data v0, :array_c

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 596
    new-array v0, v13, [F

    fill-array-data v0, :array_d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 597
    goto/16 :goto_0

    .line 583
    :pswitch_3
    new-array v0, v4, [F

    fill-array-data v0, :array_e

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 584
    new-array v0, v13, [F

    fill-array-data v0, :array_f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 585
    new-array v0, v13, [F

    fill-array-data v0, :array_10

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 586
    new-array v0, v13, [F

    fill-array-data v0, :array_11

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 587
    new-array v0, v4, [F

    fill-array-data v0, :array_12

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 588
    new-array v0, v13, [F

    fill-array-data v0, :array_13

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 589
    goto/16 :goto_0

    .line 575
    :pswitch_4
    new-array v0, v4, [F

    fill-array-data v0, :array_14

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 576
    new-array v0, v13, [F

    fill-array-data v0, :array_15

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 577
    new-array v0, v13, [F

    fill-array-data v0, :array_16

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 578
    new-array v0, v13, [F

    fill-array-data v0, :array_17

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 579
    new-array v0, v4, [F

    fill-array-data v0, :array_18

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 580
    new-array v0, v13, [F

    fill-array-data v0, :array_19

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 581
    goto/16 :goto_0

    .line 567
    :pswitch_5
    new-array v0, v4, [F

    fill-array-data v0, :array_1a

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 568
    new-array v0, v4, [F

    fill-array-data v0, :array_1b

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 569
    new-array v0, v13, [F

    fill-array-data v0, :array_1c

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 570
    new-array v0, v13, [F

    fill-array-data v0, :array_1d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 571
    new-array v0, v13, [F

    fill-array-data v0, :array_1e

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 572
    new-array v0, v13, [F

    fill-array-data v0, :array_1f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 573
    goto/16 :goto_0

    .line 559
    :pswitch_6
    new-array v0, v4, [F

    fill-array-data v0, :array_20

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 560
    new-array v0, v4, [F

    fill-array-data v0, :array_21

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 561
    new-array v0, v13, [F

    fill-array-data v0, :array_22

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 562
    new-array v0, v13, [F

    fill-array-data v0, :array_23

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 563
    new-array v0, v13, [F

    fill-array-data v0, :array_24

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 564
    new-array v0, v13, [F

    fill-array-data v0, :array_25

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 565
    goto/16 :goto_0

    .line 551
    :pswitch_7
    new-array v0, v4, [F

    fill-array-data v0, :array_26

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 552
    new-array v0, v4, [F

    fill-array-data v0, :array_27

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 553
    new-array v0, v13, [F

    fill-array-data v0, :array_28

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 554
    new-array v0, v13, [F

    fill-array-data v0, :array_29

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 555
    new-array v0, v13, [F

    fill-array-data v0, :array_2a

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 556
    new-array v0, v13, [F

    fill-array-data v0, :array_2b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 557
    goto/16 :goto_0

    .line 545
    :pswitch_8
    new-array v0, v13, [F

    fill-array-data v0, :array_2c

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 546
    new-array v0, v13, [F

    fill-array-data v0, :array_2d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 547
    new-array v0, v13, [F

    fill-array-data v0, :array_2e

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 548
    new-array v0, v13, [F

    fill-array-data v0, :array_2f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 549
    goto/16 :goto_0

    .line 539
    :pswitch_9
    new-array v0, v13, [F

    fill-array-data v0, :array_30

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 540
    new-array v0, v13, [F

    fill-array-data v0, :array_31

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 541
    new-array v0, v13, [F

    fill-array-data v0, :array_32

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 542
    new-array v0, v13, [F

    fill-array-data v0, :array_33

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 543
    goto/16 :goto_0

    .line 531
    :pswitch_a
    new-array v0, v4, [F

    fill-array-data v0, :array_34

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 532
    new-array v0, v13, [F

    fill-array-data v0, :array_35

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 533
    new-array v0, v4, [F

    fill-array-data v0, :array_36

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 534
    new-array v0, v13, [F

    fill-array-data v0, :array_37

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 535
    new-array v0, v13, [F

    fill-array-data v0, :array_38

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 536
    new-array v0, v13, [F

    fill-array-data v0, :array_39

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 537
    goto/16 :goto_0

    .line 521
    :pswitch_b
    new-array v0, v4, [F

    fill-array-data v0, :array_3a

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 522
    new-array v0, v13, [F

    fill-array-data v0, :array_3b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 523
    new-array v0, v4, [F

    fill-array-data v0, :array_3c

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 524
    new-array v0, v13, [F

    fill-array-data v0, :array_3d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 525
    new-array v0, v4, [F

    fill-array-data v0, :array_3e

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 526
    new-array v0, v13, [F

    fill-array-data v0, :array_3f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 527
    new-array v0, v13, [F

    fill-array-data v0, :array_40

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 528
    new-array v0, v13, [F

    fill-array-data v0, :array_41

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 529
    goto/16 :goto_0

    .line 513
    :pswitch_c
    new-array v0, v4, [F

    fill-array-data v0, :array_42

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 514
    new-array v0, v13, [F

    fill-array-data v0, :array_43

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 515
    new-array v0, v4, [F

    fill-array-data v0, :array_44

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 516
    new-array v0, v13, [F

    fill-array-data v0, :array_45

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 517
    new-array v0, v13, [F

    fill-array-data v0, :array_46

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 518
    new-array v0, v13, [F

    fill-array-data v0, :array_47

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 519
    goto/16 :goto_0

    .line 499
    :pswitch_d
    new-array v0, v4, [F

    fill-array-data v0, :array_48

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 500
    new-array v0, v4, [F

    fill-array-data v0, :array_49

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 501
    new-array v0, v4, [F

    fill-array-data v0, :array_4a

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 502
    new-array v0, v4, [F

    fill-array-data v0, :array_4b

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 503
    new-array v0, v4, [F

    fill-array-data v0, :array_4c

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 504
    new-array v0, v4, [F

    fill-array-data v0, :array_4d

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 505
    new-array v0, v4, [F

    fill-array-data v0, :array_4e

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 506
    new-array v0, v4, [F

    fill-array-data v0, :array_4f

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 507
    new-array v0, v4, [F

    fill-array-data v0, :array_50

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 508
    new-array v0, v4, [F

    fill-array-data v0, :array_51

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 509
    const/high16 v0, 0x41900000    # 18.0f

    const-string v1, "\u53ef"

    invoke-virtual {v8, v1, v12, v0, v11}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 510
    const/high16 v0, 0x41f00000    # 30.0f

    const-string v1, "\u53d8"

    invoke-virtual {v8, v1, v12, v0, v11}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 511
    goto/16 :goto_0

    .line 489
    :pswitch_e
    invoke-virtual {v8, v9, v7, v6, v5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 490
    const/high16 v0, 0x40800000    # 4.0f

    const/high16 v1, 0x41b00000    # 22.0f

    const/high16 v2, 0x41c00000    # 24.0f

    const/high16 v5, 0x42080000    # 34.0f

    const/high16 v6, 0x40600000    # 3.5f

    move-object/from16 p0, v8

    move/from16 p1, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v5

    move/from16 p5, v6

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 491
    const/high16 v0, 0x40d00000    # 6.5f

    const/high16 v1, 0x41c40000    # 24.5f

    const/high16 v2, 0x41500000    # 13.0f

    const/high16 v5, 0x41e80000    # 29.0f

    const/high16 v6, 0x3fc00000    # 1.5f

    move/from16 p1, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v5

    move/from16 p5, v6

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 492
    const/high16 v0, 0x41700000    # 15.0f

    const/high16 v2, 0x41ac0000    # 21.5f

    move/from16 p1, v0

    move/from16 p3, v2

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 493
    const/high16 v0, 0x41680000    # 14.5f

    const/high16 v1, 0x421a0000    # 38.5f

    const/high16 v2, 0x40b00000    # 5.5f

    invoke-virtual {v8, v2, v14, v0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillOval(FFFF)V

    .line 494
    const/high16 v0, 0x41b40000    # 22.5f

    const/high16 v2, 0x41580000    # 13.5f

    invoke-virtual {v8, v2, v14, v0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillOval(FFFF)V

    .line 495
    new-array v0, v4, [F

    fill-array-data v0, :array_52

    const v1, 0x40b28f5c    # 5.58f

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 496
    new-array v0, v13, [F

    fill-array-data v0, :array_53

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 497
    goto/16 :goto_0

    .line 483
    :pswitch_f
    new-array v0, v4, [F

    fill-array-data v0, :array_54

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 484
    new-array v0, v13, [F

    fill-array-data v0, :array_55

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 485
    new-array v0, v4, [F

    fill-array-data v0, :array_56

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 486
    new-array v0, v13, [F

    fill-array-data v0, :array_57

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 487
    goto/16 :goto_0

    .line 479
    :pswitch_10
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_58

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 480
    new-array v0, v13, [F

    fill-array-data v0, :array_59

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 481
    goto/16 :goto_0

    .line 475
    :pswitch_11
    const/16 v0, 0xa

    const/high16 v1, 0x40c00000    # 6.0f

    new-array v0, v0, [F

    fill-array-data v0, :array_5a

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 476
    new-array v0, v13, [F

    fill-array-data v0, :array_5b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 477
    goto/16 :goto_0

    .line 471
    :pswitch_12
    new-array v0, v13, [F

    fill-array-data v0, :array_5c

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 472
    new-array v0, v13, [F

    fill-array-data v0, :array_5d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 473
    goto/16 :goto_0

    .line 467
    :pswitch_13
    const/high16 v1, 0x40b00000    # 5.5f

    new-array v0, v13, [F

    fill-array-data v0, :array_5e

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 468
    new-array v0, v13, [F

    fill-array-data v0, :array_5f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 469
    goto/16 :goto_0

    .line 463
    :pswitch_14
    new-array v0, v4, [F

    fill-array-data v0, :array_60

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 464
    new-array v0, v13, [F

    fill-array-data v0, :array_61

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 465
    goto/16 :goto_0

    .line 449
    :pswitch_15
    new-array v0, v4, [F

    fill-array-data v0, :array_62

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 450
    new-array v0, v4, [F

    fill-array-data v0, :array_63

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 451
    new-array v0, v4, [F

    fill-array-data v0, :array_64

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 452
    new-array v0, v4, [F

    fill-array-data v0, :array_65

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 453
    new-array v0, v4, [F

    fill-array-data v0, :array_66

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 454
    new-array v0, v4, [F

    fill-array-data v0, :array_67

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 455
    new-array v0, v4, [F

    fill-array-data v0, :array_68

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 456
    new-array v0, v4, [F

    fill-array-data v0, :array_69

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 457
    new-array v0, v4, [F

    fill-array-data v0, :array_6a

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 458
    new-array v0, v4, [F

    fill-array-data v0, :array_6b

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 459
    const/high16 v0, 0x41900000    # 18.0f

    const-string v1, "\u53ef"

    invoke-virtual {v8, v1, v12, v0, v11}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 460
    const/high16 v0, 0x41f00000    # 30.0f

    const-string v1, "\u53d8"

    invoke-virtual {v8, v1, v12, v0, v11}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 461
    goto/16 :goto_0

    .line 439
    :pswitch_16
    invoke-virtual {v8, v9, v7, v6, v5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 440
    const/high16 v0, 0x40800000    # 4.0f

    const/high16 v1, 0x41b00000    # 22.0f

    const/high16 v2, 0x41c00000    # 24.0f

    const/high16 v5, 0x42080000    # 34.0f

    const/high16 v6, 0x40600000    # 3.5f

    move-object/from16 p0, v8

    move/from16 p1, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v5

    move/from16 p5, v6

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 441
    const/high16 v0, 0x40d00000    # 6.5f

    const/high16 v1, 0x41c40000    # 24.5f

    const/high16 v2, 0x41500000    # 13.0f

    const/high16 v5, 0x41e80000    # 29.0f

    const/high16 v6, 0x3fc00000    # 1.5f

    move/from16 p1, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v5

    move/from16 p5, v6

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 442
    const/high16 v0, 0x41700000    # 15.0f

    const/high16 v2, 0x41ac0000    # 21.5f

    move/from16 p1, v0

    move/from16 p3, v2

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 443
    const/high16 v0, 0x41680000    # 14.5f

    const/high16 v1, 0x421a0000    # 38.5f

    const/high16 v2, 0x40b00000    # 5.5f

    invoke-virtual {v8, v2, v14, v0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillOval(FFFF)V

    .line 444
    const/high16 v0, 0x41b40000    # 22.5f

    const/high16 v2, 0x41580000    # 13.5f

    invoke-virtual {v8, v2, v14, v0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillOval(FFFF)V

    .line 445
    new-array v0, v4, [F

    fill-array-data v0, :array_6c

    const v1, 0x40b28f5c    # 5.58f

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 446
    new-array v0, v13, [F

    fill-array-data v0, :array_6d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 447
    goto/16 :goto_0

    .line 433
    :pswitch_17
    new-array v0, v13, [F

    fill-array-data v0, :array_6e

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 434
    new-array v0, v13, [F

    fill-array-data v0, :array_6f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 435
    new-array v0, v13, [F

    fill-array-data v0, :array_70

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 436
    new-array v0, v13, [F

    fill-array-data v0, :array_71

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 437
    goto/16 :goto_0

    .line 425
    :pswitch_18
    new-array v0, v4, [F

    fill-array-data v0, :array_72

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 426
    new-array v0, v13, [F

    fill-array-data v0, :array_73

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 427
    new-array v0, v4, [F

    fill-array-data v0, :array_74

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 428
    new-array v0, v13, [F

    fill-array-data v0, :array_75

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 429
    new-array v0, v13, [F

    fill-array-data v0, :array_76

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 430
    new-array v0, v13, [F

    fill-array-data v0, :array_77

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 431
    goto/16 :goto_0

    .line 417
    :pswitch_19
    new-array v0, v4, [F

    fill-array-data v0, :array_78

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 418
    new-array v0, v4, [F

    fill-array-data v0, :array_79

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 419
    new-array v0, v13, [F

    fill-array-data v0, :array_7a

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 420
    new-array v0, v13, [F

    fill-array-data v0, :array_7b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 421
    new-array v0, v13, [F

    fill-array-data v0, :array_7c

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 422
    new-array v0, v13, [F

    fill-array-data v0, :array_7d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 423
    goto/16 :goto_0

    .line 411
    :pswitch_1a
    new-array v0, v13, [F

    fill-array-data v0, :array_7e

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 412
    new-array v0, v13, [F

    fill-array-data v0, :array_7f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 413
    new-array v0, v13, [F

    fill-array-data v0, :array_80

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 414
    new-array v0, v13, [F

    fill-array-data v0, :array_81

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 415
    goto/16 :goto_0

    .line 403
    :pswitch_1b
    new-array v0, v4, [F

    fill-array-data v0, :array_82

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 404
    new-array v0, v13, [F

    fill-array-data v0, :array_83

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 405
    new-array v0, v4, [F

    fill-array-data v0, :array_84

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 406
    new-array v0, v13, [F

    fill-array-data v0, :array_85

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 407
    new-array v0, v13, [F

    fill-array-data v0, :array_86

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 408
    new-array v0, v13, [F

    fill-array-data v0, :array_87

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 409
    goto/16 :goto_0

    .line 389
    :pswitch_1c
    new-array v0, v4, [F

    fill-array-data v0, :array_88

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 390
    new-array v0, v4, [F

    fill-array-data v0, :array_89

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 391
    new-array v0, v4, [F

    fill-array-data v0, :array_8a

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 392
    new-array v0, v4, [F

    fill-array-data v0, :array_8b

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 393
    new-array v0, v4, [F

    fill-array-data v0, :array_8c

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 394
    new-array v0, v4, [F

    fill-array-data v0, :array_8d

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 395
    new-array v0, v4, [F

    fill-array-data v0, :array_8e

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 396
    new-array v0, v4, [F

    fill-array-data v0, :array_8f

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 397
    new-array v0, v4, [F

    fill-array-data v0, :array_90

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 398
    new-array v0, v4, [F

    fill-array-data v0, :array_91

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 399
    const/high16 v0, 0x41900000    # 18.0f

    const-string v1, "\u53ef"

    invoke-virtual {v8, v1, v12, v0, v11}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 400
    const/high16 v0, 0x41f00000    # 30.0f

    const-string v1, "\u53d8"

    invoke-virtual {v8, v1, v12, v0, v11}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 401
    goto/16 :goto_0

    .line 379
    :pswitch_1d
    invoke-virtual {v8, v9, v7, v6, v5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->text(Ljava/lang/String;FFF)V

    .line 380
    const/high16 v0, 0x40800000    # 4.0f

    const/high16 v1, 0x41b00000    # 22.0f

    const/high16 v2, 0x41c00000    # 24.0f

    const/high16 v5, 0x42080000    # 34.0f

    const/high16 v6, 0x40600000    # 3.5f

    move-object/from16 p0, v8

    move/from16 p1, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v5

    move/from16 p5, v6

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 381
    const/high16 v0, 0x40d00000    # 6.5f

    const/high16 v1, 0x41c40000    # 24.5f

    const/high16 v2, 0x41500000    # 13.0f

    const/high16 v5, 0x41e80000    # 29.0f

    const/high16 v6, 0x3fc00000    # 1.5f

    move/from16 p1, v0

    move/from16 p2, v1

    move/from16 p3, v2

    move/from16 p4, v5

    move/from16 p5, v6

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 382
    const/high16 v0, 0x41700000    # 15.0f

    const/high16 v2, 0x41ac0000    # 21.5f

    move/from16 p1, v0

    move/from16 p3, v2

    invoke-virtual/range {p0 .. p5}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillRoundRect(FFFFF)V

    .line 383
    const/high16 v0, 0x41680000    # 14.5f

    const/high16 v1, 0x421a0000    # 38.5f

    const/high16 v2, 0x40b00000    # 5.5f

    invoke-virtual {v8, v2, v14, v0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillOval(FFFF)V

    .line 384
    const/high16 v0, 0x41b40000    # 22.5f

    const/high16 v2, 0x41580000    # 13.5f

    invoke-virtual {v8, v2, v14, v0, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillOval(FFFF)V

    .line 385
    new-array v0, v4, [F

    fill-array-data v0, :array_92

    const v1, 0x40b28f5c    # 5.58f

    invoke-virtual {v8, v0, v1, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 386
    new-array v0, v13, [F

    fill-array-data v0, :array_93

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 387
    goto/16 :goto_0

    .line 373
    :pswitch_1e
    new-array v0, v13, [F

    fill-array-data v0, :array_94

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 374
    new-array v0, v13, [F

    fill-array-data v0, :array_95

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 375
    new-array v0, v13, [F

    fill-array-data v0, :array_96

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 376
    new-array v0, v13, [F

    fill-array-data v0, :array_97

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 377
    goto/16 :goto_0

    .line 365
    :pswitch_1f
    new-array v0, v4, [F

    fill-array-data v0, :array_98

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 366
    new-array v0, v13, [F

    fill-array-data v0, :array_99

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 367
    new-array v0, v4, [F

    fill-array-data v0, :array_9a

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 368
    new-array v0, v13, [F

    fill-array-data v0, :array_9b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 369
    new-array v0, v13, [F

    fill-array-data v0, :array_9c

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 370
    new-array v0, v13, [F

    fill-array-data v0, :array_9d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 371
    goto/16 :goto_0

    .line 357
    :pswitch_20
    new-array v0, v4, [F

    fill-array-data v0, :array_9e

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 358
    new-array v0, v4, [F

    fill-array-data v0, :array_9f

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 359
    new-array v0, v13, [F

    fill-array-data v0, :array_a0

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 360
    new-array v0, v13, [F

    fill-array-data v0, :array_a1

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 361
    new-array v0, v13, [F

    fill-array-data v0, :array_a2

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 362
    new-array v0, v13, [F

    fill-array-data v0, :array_a3

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 363
    goto/16 :goto_0

    .line 351
    :pswitch_21
    new-array v0, v13, [F

    fill-array-data v0, :array_a4

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 352
    new-array v0, v13, [F

    fill-array-data v0, :array_a5

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 353
    new-array v0, v13, [F

    fill-array-data v0, :array_a6

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 354
    new-array v0, v13, [F

    fill-array-data v0, :array_a7

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 355
    goto/16 :goto_0

    .line 343
    :pswitch_22
    new-array v0, v4, [F

    fill-array-data v0, :array_a8

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 344
    new-array v0, v13, [F

    fill-array-data v0, :array_a9

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 345
    new-array v0, v4, [F

    fill-array-data v0, :array_aa

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 346
    new-array v0, v13, [F

    fill-array-data v0, :array_ab

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 347
    new-array v0, v4, [F

    fill-array-data v0, :array_ac

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 348
    new-array v0, v13, [F

    fill-array-data v0, :array_ad

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 349
    goto/16 :goto_0

    .line 336
    :pswitch_23
    new-array v0, v13, [F

    fill-array-data v0, :array_ae

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 337
    new-array v0, v13, [F

    fill-array-data v0, :array_af

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 338
    new-array v0, v13, [F

    fill-array-data v0, :array_b0

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 339
    new-array v0, v13, [F

    fill-array-data v0, :array_b1

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 340
    new-array v0, v4, [F

    fill-array-data v0, :array_b2

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 341
    goto/16 :goto_0

    .line 327
    :pswitch_24
    new-array v0, v13, [F

    fill-array-data v0, :array_b3

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 328
    new-array v0, v4, [F

    fill-array-data v0, :array_b4

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 329
    new-array v0, v13, [F

    fill-array-data v0, :array_b5

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 330
    new-array v0, v4, [F

    fill-array-data v0, :array_b6

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 331
    new-array v0, v13, [F

    fill-array-data v0, :array_b7

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 332
    new-array v0, v13, [F

    fill-array-data v0, :array_b8

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 333
    new-array v0, v13, [F

    fill-array-data v0, :array_b9

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 334
    goto/16 :goto_0

    .line 321
    :pswitch_25
    new-array v0, v13, [F

    fill-array-data v0, :array_ba

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 322
    new-array v0, v13, [F

    fill-array-data v0, :array_bb

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 323
    new-array v0, v13, [F

    fill-array-data v0, :array_bc

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 324
    new-array v0, v13, [F

    fill-array-data v0, :array_bd

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 325
    goto/16 :goto_0

    .line 315
    :pswitch_26
    new-array v0, v13, [F

    fill-array-data v0, :array_be

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 316
    new-array v0, v13, [F

    fill-array-data v0, :array_bf

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 317
    new-array v0, v13, [F

    fill-array-data v0, :array_c0

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 318
    new-array v0, v13, [F

    fill-array-data v0, :array_c1

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 319
    goto/16 :goto_0

    .line 308
    :pswitch_27
    new-array v0, v13, [F

    fill-array-data v0, :array_c2

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 309
    new-array v0, v13, [F

    fill-array-data v0, :array_c3

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 310
    new-array v0, v13, [F

    fill-array-data v0, :array_c4

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 311
    new-array v0, v13, [F

    fill-array-data v0, :array_c5

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 312
    new-array v0, v4, [F

    fill-array-data v0, :array_c6

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 313
    goto/16 :goto_0

    .line 301
    :pswitch_28
    new-array v0, v13, [F

    fill-array-data v0, :array_c7

    invoke-virtual {v8, v0, v10, v15}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 302
    new-array v0, v13, [F

    fill-array-data v0, :array_c8

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 303
    new-array v0, v13, [F

    fill-array-data v0, :array_c9

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 304
    new-array v0, v13, [F

    fill-array-data v0, :array_ca

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 305
    new-array v0, v4, [F

    fill-array-data v0, :array_cb

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 306
    goto/16 :goto_0

    .line 293
    :pswitch_29
    new-array v0, v4, [F

    fill-array-data v0, :array_cc

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 294
    new-array v0, v13, [F

    fill-array-data v0, :array_cd

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 295
    new-array v0, v13, [F

    fill-array-data v0, :array_ce

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 296
    new-array v0, v13, [F

    fill-array-data v0, :array_cf

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 297
    new-array v0, v13, [F

    fill-array-data v0, :array_d0

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 298
    new-array v0, v13, [F

    fill-array-data v0, :array_d1

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 299
    goto/16 :goto_0

    .line 287
    :pswitch_2a
    new-array v0, v4, [F

    fill-array-data v0, :array_d2

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 288
    new-array v0, v13, [F

    fill-array-data v0, :array_d3

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 289
    new-array v0, v13, [F

    fill-array-data v0, :array_d4

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 290
    new-array v0, v13, [F

    fill-array-data v0, :array_d5

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 291
    goto/16 :goto_0

    .line 281
    :pswitch_2b
    new-array v0, v4, [F

    fill-array-data v0, :array_d6

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 282
    new-array v0, v13, [F

    fill-array-data v0, :array_d7

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 283
    new-array v0, v13, [F

    fill-array-data v0, :array_d8

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 284
    new-array v0, v13, [F

    fill-array-data v0, :array_d9

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 285
    goto/16 :goto_0

    .line 275
    :pswitch_2c
    new-array v0, v4, [F

    fill-array-data v0, :array_da

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 276
    new-array v0, v13, [F

    fill-array-data v0, :array_db

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 277
    new-array v0, v13, [F

    fill-array-data v0, :array_dc

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 278
    new-array v0, v13, [F

    fill-array-data v0, :array_dd

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 279
    goto/16 :goto_0

    .line 265
    :pswitch_2d
    new-array v0, v4, [F

    fill-array-data v0, :array_de

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 266
    new-array v0, v13, [F

    fill-array-data v0, :array_df

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 267
    new-array v0, v4, [F

    fill-array-data v0, :array_e0

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 268
    new-array v0, v13, [F

    fill-array-data v0, :array_e1

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 269
    new-array v0, v4, [F

    fill-array-data v0, :array_e2

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 270
    new-array v0, v13, [F

    fill-array-data v0, :array_e3

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 271
    new-array v0, v13, [F

    fill-array-data v0, :array_e4

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 272
    new-array v0, v13, [F

    fill-array-data v0, :array_e5

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 273
    goto/16 :goto_0

    .line 255
    :pswitch_2e
    new-array v0, v4, [F

    fill-array-data v0, :array_e6

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 256
    new-array v0, v13, [F

    fill-array-data v0, :array_e7

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 257
    new-array v0, v4, [F

    fill-array-data v0, :array_e8

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 258
    new-array v0, v13, [F

    fill-array-data v0, :array_e9

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 259
    new-array v0, v4, [F

    fill-array-data v0, :array_ea

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 260
    new-array v0, v13, [F

    fill-array-data v0, :array_eb

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 261
    new-array v0, v13, [F

    fill-array-data v0, :array_ec

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 262
    new-array v0, v13, [F

    fill-array-data v0, :array_ed

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 263
    goto/16 :goto_0

    .line 247
    :pswitch_2f
    new-array v0, v4, [F

    fill-array-data v0, :array_ee

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 248
    new-array v0, v13, [F

    fill-array-data v0, :array_ef

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 249
    new-array v0, v4, [F

    fill-array-data v0, :array_f0

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 250
    new-array v0, v13, [F

    fill-array-data v0, :array_f1

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 251
    new-array v0, v4, [F

    fill-array-data v0, :array_f2

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 252
    new-array v0, v13, [F

    fill-array-data v0, :array_f3

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 253
    goto/16 :goto_0

    .line 241
    :pswitch_30
    new-array v0, v4, [F

    fill-array-data v0, :array_f4

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 242
    new-array v0, v4, [F

    fill-array-data v0, :array_f5

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 243
    new-array v0, v13, [F

    fill-array-data v0, :array_f6

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 244
    new-array v0, v13, [F

    fill-array-data v0, :array_f7

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 245
    goto/16 :goto_0

    .line 235
    :pswitch_31
    new-array v0, v4, [F

    fill-array-data v0, :array_f8

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 236
    new-array v0, v4, [F

    fill-array-data v0, :array_f9

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 237
    new-array v0, v13, [F

    fill-array-data v0, :array_fa

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 238
    new-array v0, v13, [F

    fill-array-data v0, :array_fb

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 239
    goto/16 :goto_0

    .line 227
    :pswitch_32
    new-array v0, v4, [F

    fill-array-data v0, :array_fc

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 228
    new-array v0, v13, [F

    fill-array-data v0, :array_fd

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 229
    new-array v0, v4, [F

    fill-array-data v0, :array_fe

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 230
    new-array v0, v13, [F

    fill-array-data v0, :array_ff

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 231
    new-array v0, v4, [F

    fill-array-data v0, :array_100

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 232
    new-array v0, v13, [F

    fill-array-data v0, :array_101

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 233
    goto/16 :goto_0

    .line 221
    :pswitch_33
    new-array v0, v4, [F

    fill-array-data v0, :array_102

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 222
    new-array v0, v13, [F

    fill-array-data v0, :array_103

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 223
    new-array v0, v4, [F

    fill-array-data v0, :array_104

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 224
    new-array v0, v13, [F

    fill-array-data v0, :array_105

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 225
    goto/16 :goto_0

    .line 217
    :pswitch_34
    new-array v0, v13, [F

    fill-array-data v0, :array_106

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 218
    new-array v0, v13, [F

    fill-array-data v0, :array_107

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 219
    goto/16 :goto_0

    .line 211
    :pswitch_35
    new-array v0, v4, [F

    fill-array-data v0, :array_108

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 212
    new-array v0, v13, [F

    fill-array-data v0, :array_109

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 213
    new-array v0, v4, [F

    fill-array-data v0, :array_10a

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 214
    new-array v0, v13, [F

    fill-array-data v0, :array_10b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 215
    goto/16 :goto_0

    .line 200
    :pswitch_36
    new-array v0, v4, [F

    fill-array-data v0, :array_10c

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 201
    new-array v0, v4, [F

    fill-array-data v0, :array_10d

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 202
    new-array v0, v13, [F

    fill-array-data v0, :array_10e

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 203
    new-array v0, v4, [F

    fill-array-data v0, :array_10f

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 204
    new-array v0, v13, [F

    fill-array-data v0, :array_110

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 205
    new-array v0, v4, [F

    fill-array-data v0, :array_111

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 206
    new-array v0, v13, [F

    fill-array-data v0, :array_112

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 207
    new-array v0, v13, [F

    fill-array-data v0, :array_113

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 208
    new-array v0, v13, [F

    fill-array-data v0, :array_114

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 209
    goto/16 :goto_0

    .line 194
    :pswitch_37
    new-array v0, v4, [F

    fill-array-data v0, :array_115

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 195
    new-array v0, v13, [F

    fill-array-data v0, :array_116

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 196
    new-array v0, v4, [F

    fill-array-data v0, :array_117

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 197
    new-array v0, v13, [F

    fill-array-data v0, :array_118

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 198
    goto/16 :goto_0

    .line 186
    :pswitch_38
    new-array v0, v4, [F

    fill-array-data v0, :array_119

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 187
    new-array v0, v13, [F

    fill-array-data v0, :array_11a

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 188
    new-array v0, v4, [F

    fill-array-data v0, :array_11b

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 189
    new-array v0, v13, [F

    fill-array-data v0, :array_11c

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 190
    new-array v0, v13, [F

    fill-array-data v0, :array_11d

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 191
    new-array v0, v13, [F

    fill-array-data v0, :array_11e

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 192
    goto/16 :goto_0

    .line 178
    :pswitch_39
    new-array v0, v4, [F

    fill-array-data v0, :array_11f

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 179
    new-array v0, v13, [F

    fill-array-data v0, :array_120

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 180
    new-array v0, v4, [F

    fill-array-data v0, :array_121

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 181
    new-array v0, v13, [F

    fill-array-data v0, :array_122

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 182
    new-array v0, v13, [F

    fill-array-data v0, :array_123

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 183
    new-array v0, v13, [F

    fill-array-data v0, :array_124

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 184
    goto/16 :goto_0

    .line 170
    :pswitch_3a
    new-array v0, v4, [F

    fill-array-data v0, :array_125

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 171
    new-array v0, v13, [F

    fill-array-data v0, :array_126

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 172
    new-array v0, v4, [F

    fill-array-data v0, :array_127

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 173
    new-array v0, v13, [F

    fill-array-data v0, :array_128

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 174
    new-array v0, v13, [F

    fill-array-data v0, :array_129

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 175
    new-array v0, v13, [F

    fill-array-data v0, :array_12a

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 176
    goto/16 :goto_0

    .line 164
    :pswitch_3b
    new-array v0, v4, [F

    fill-array-data v0, :array_12b

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 165
    new-array v0, v13, [F

    fill-array-data v0, :array_12c

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 166
    new-array v0, v13, [F

    fill-array-data v0, :array_12d

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 167
    new-array v0, v13, [F

    fill-array-data v0, :array_12e

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 168
    goto/16 :goto_0

    .line 160
    :pswitch_3c
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_12f

    const/high16 v1, 0x40d00000    # 6.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 161
    new-array v0, v13, [F

    fill-array-data v0, :array_130

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 162
    goto/16 :goto_0

    .line 152
    :pswitch_3d
    new-array v0, v4, [F

    fill-array-data v0, :array_131

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 153
    new-array v0, v13, [F

    fill-array-data v0, :array_132

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 154
    new-array v0, v4, [F

    fill-array-data v0, :array_133

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 155
    new-array v0, v13, [F

    fill-array-data v0, :array_134

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 156
    new-array v0, v4, [F

    fill-array-data v0, :array_135

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 157
    new-array v0, v13, [F

    fill-array-data v0, :array_136

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 158
    goto/16 :goto_0

    .line 144
    :pswitch_3e
    new-array v0, v4, [F

    fill-array-data v0, :array_137

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 145
    new-array v0, v13, [F

    fill-array-data v0, :array_138

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 146
    new-array v0, v4, [F

    fill-array-data v0, :array_139

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 147
    new-array v0, v13, [F

    fill-array-data v0, :array_13a

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 148
    new-array v0, v4, [F

    fill-array-data v0, :array_13b

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 149
    new-array v0, v13, [F

    fill-array-data v0, :array_13c

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 150
    goto/16 :goto_0

    .line 140
    :pswitch_3f
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_13d

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 141
    new-array v0, v13, [F

    fill-array-data v0, :array_13e

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 142
    goto/16 :goto_0

    .line 134
    :pswitch_40
    new-array v0, v4, [F

    fill-array-data v0, :array_13f

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 135
    new-array v0, v13, [F

    fill-array-data v0, :array_140

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 136
    new-array v0, v4, [F

    fill-array-data v0, :array_141

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 137
    new-array v0, v13, [F

    fill-array-data v0, :array_142

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 138
    goto/16 :goto_0

    .line 130
    :pswitch_41
    new-array v0, v13, [F

    fill-array-data v0, :array_143

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 131
    new-array v0, v13, [F

    fill-array-data v0, :array_144

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 132
    goto/16 :goto_0

    .line 124
    :pswitch_42
    new-array v0, v4, [F

    fill-array-data v0, :array_145

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 125
    new-array v0, v13, [F

    fill-array-data v0, :array_146

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 126
    new-array v0, v4, [F

    fill-array-data v0, :array_147

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 127
    new-array v0, v13, [F

    fill-array-data v0, :array_148

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 128
    goto/16 :goto_0

    .line 120
    :pswitch_43
    new-array v0, v13, [F

    fill-array-data v0, :array_149

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 121
    new-array v0, v13, [F

    fill-array-data v0, :array_14a

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 122
    goto/16 :goto_0

    .line 116
    :pswitch_44
    new-array v0, v4, [F

    fill-array-data v0, :array_14b

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 117
    new-array v0, v13, [F

    fill-array-data v0, :array_14c

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 118
    goto/16 :goto_0

    .line 107
    :pswitch_45
    new-array v0, v4, [F

    fill-array-data v0, :array_14d

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 108
    new-array v0, v4, [F

    fill-array-data v0, :array_14e

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 109
    new-array v0, v13, [F

    fill-array-data v0, :array_14f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 110
    new-array v0, v4, [F

    fill-array-data v0, :array_150

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 111
    new-array v0, v13, [F

    fill-array-data v0, :array_151

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 112
    new-array v0, v13, [F

    fill-array-data v0, :array_152

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 113
    new-array v0, v13, [F

    fill-array-data v0, :array_153

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 114
    goto/16 :goto_0

    .line 101
    :pswitch_46
    new-array v0, v4, [F

    fill-array-data v0, :array_154

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 102
    new-array v0, v13, [F

    fill-array-data v0, :array_155

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 103
    new-array v0, v4, [F

    fill-array-data v0, :array_156

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 104
    new-array v0, v13, [F

    fill-array-data v0, :array_157

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 105
    goto/16 :goto_0

    .line 93
    :pswitch_47
    new-array v0, v4, [F

    fill-array-data v0, :array_158

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 94
    new-array v0, v13, [F

    fill-array-data v0, :array_159

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 95
    new-array v0, v13, [F

    fill-array-data v0, :array_15a

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 96
    new-array v0, v13, [F

    fill-array-data v0, :array_15b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 97
    new-array v0, v13, [F

    fill-array-data v0, :array_15c

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 98
    new-array v0, v13, [F

    fill-array-data v0, :array_15d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 99
    goto/16 :goto_0

    .line 87
    :pswitch_48
    new-array v0, v4, [F

    fill-array-data v0, :array_15e

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 88
    new-array v0, v13, [F

    fill-array-data v0, :array_15f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 89
    new-array v0, v13, [F

    fill-array-data v0, :array_160

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 90
    new-array v0, v13, [F

    fill-array-data v0, :array_161

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 91
    goto/16 :goto_0

    .line 81
    :pswitch_49
    new-array v0, v4, [F

    fill-array-data v0, :array_162

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 82
    new-array v0, v13, [F

    fill-array-data v0, :array_163

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 83
    new-array v0, v13, [F

    fill-array-data v0, :array_164

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 84
    new-array v0, v13, [F

    fill-array-data v0, :array_165

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 85
    goto/16 :goto_0

    .line 75
    :pswitch_4a
    new-array v0, v4, [F

    fill-array-data v0, :array_166

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 76
    new-array v0, v13, [F

    fill-array-data v0, :array_167

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 77
    new-array v0, v13, [F

    fill-array-data v0, :array_168

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 78
    new-array v0, v13, [F

    fill-array-data v0, :array_169

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 79
    goto/16 :goto_0

    .line 71
    :pswitch_4b
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_16a

    const/high16 v1, 0x40d00000    # 6.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 72
    new-array v0, v13, [F

    fill-array-data v0, :array_16b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 73
    goto/16 :goto_0

    .line 63
    :pswitch_4c
    new-array v0, v4, [F

    fill-array-data v0, :array_16c

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 64
    new-array v0, v13, [F

    fill-array-data v0, :array_16d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 65
    new-array v0, v4, [F

    fill-array-data v0, :array_16e

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 66
    new-array v0, v13, [F

    fill-array-data v0, :array_16f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 67
    new-array v0, v4, [F

    fill-array-data v0, :array_170

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 68
    new-array v0, v13, [F

    fill-array-data v0, :array_171

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 69
    goto/16 :goto_0

    .line 57
    :pswitch_4d
    new-array v0, v4, [F

    fill-array-data v0, :array_172

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 58
    new-array v0, v4, [F

    fill-array-data v0, :array_173

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 59
    new-array v0, v13, [F

    fill-array-data v0, :array_174

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 60
    new-array v0, v13, [F

    fill-array-data v0, :array_175

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 61
    goto/16 :goto_0

    .line 53
    :pswitch_4e
    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_176

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 54
    new-array v0, v13, [F

    fill-array-data v0, :array_177

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 55
    goto/16 :goto_0

    .line 47
    :pswitch_4f
    new-array v0, v4, [F

    fill-array-data v0, :array_178

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 48
    new-array v0, v13, [F

    fill-array-data v0, :array_179

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 49
    new-array v0, v4, [F

    fill-array-data v0, :array_17a

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 50
    new-array v0, v13, [F

    fill-array-data v0, :array_17b

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 51
    goto :goto_0

    .line 43
    :pswitch_50
    new-array v0, v13, [F

    fill-array-data v0, :array_17c

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 44
    new-array v0, v13, [F

    fill-array-data v0, :array_17d

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 45
    goto :goto_0

    .line 37
    :pswitch_51
    new-array v0, v4, [F

    fill-array-data v0, :array_17e

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 38
    new-array v0, v13, [F

    fill-array-data v0, :array_17f

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 39
    new-array v0, v4, [F

    fill-array-data v0, :array_180

    invoke-virtual {v8, v0, v10, v2}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 40
    new-array v0, v13, [F

    fill-array-data v0, :array_181

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 41
    goto :goto_0

    .line 33
    :pswitch_52
    new-array v0, v13, [F

    fill-array-data v0, :array_182

    const/high16 v1, 0x40b00000    # 5.5f

    invoke-virtual {v8, v0, v10, v1}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 34
    new-array v0, v13, [F

    fill-array-data v0, :array_183

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 35
    goto :goto_0

    .line 29
    :pswitch_53
    new-array v0, v4, [F

    fill-array-data v0, :array_184

    invoke-virtual {v8, v0, v10, v3}, Lio/github/ybshayu/ns/ui/LanePainter$G;->strokePoly([FFF)V

    .line 30
    new-array v0, v13, [F

    fill-array-data v0, :array_185

    invoke-virtual {v8, v0}, Lio/github/ybshayu/ns/ui/LanePainter$G;->fillPoly([F)V

    .line 31
    nop

    .line 611
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_53
        :pswitch_52
        :pswitch_51
        :pswitch_50
        :pswitch_4f
        :pswitch_4e
        :pswitch_4d
        :pswitch_4c
        :pswitch_4b
        :pswitch_4a
        :pswitch_49
        :pswitch_48
        :pswitch_47
        :pswitch_46
        :pswitch_45
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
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
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41600000    # 14.0f
        0x41400000    # 12.0f
        0x41600000    # 14.0f
    .end array-data

    :array_1
    .array-data 4
        0x40a00000    # 5.0f
        0x41600000    # 14.0f
        0x41580000    # 13.5f
        0x40eccccd    # 7.4f
        0x41580000    # 13.5f
        0x41a4cccd    # 20.6f
    .end array-data

    :array_2
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x42080000    # 34.0f
    .end array-data

    :array_3
    .array-data 4
        0x41e00000    # 28.0f
        0x42200000    # 40.0f
        0x41b80000    # 23.0f
        0x42080000    # 34.0f
        0x42040000    # 33.0f
        0x42080000    # 34.0f
    .end array-data

    :array_4
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41800000    # 16.0f
        0x41400000    # 12.0f
        0x41800000    # 16.0f
    .end array-data

    :array_5
    .array-data 4
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x41580000    # 13.5f
        0x41166666    # 9.4f
        0x41580000    # 13.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_6
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
        0x42180000    # 38.0f
    .end array-data

    :array_7
    .array-data 4
        0x41e00000    # 28.0f
        0x42300000    # 44.0f
        0x41b80000    # 23.0f
        0x42180000    # 38.0f
        0x42040000    # 33.0f
        0x42180000    # 38.0f
    .end array-data

    :array_8
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_9
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_a
    .array-data 4
        0x41a00000    # 20.0f
        0x42180000    # 38.0f
        0x41400000    # 12.0f
        0x42180000    # 38.0f
        0x41400000    # 12.0f
        0x42380000    # 46.0f
    .end array-data

    :array_b
    .array-data 4
        0x41400000    # 12.0f
        0x42500000    # 52.0f
        0x40e00000    # 7.0f
        0x42380000    # 46.0f
        0x41880000    # 17.0f
        0x42380000    # 46.0f
    .end array-data

    :array_c
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
    .end array-data

    :array_d
    .array-data 4
        0x420c0000    # 35.0f
        0x41e00000    # 28.0f
        0x41d40000    # 26.5f
        0x41ab3333    # 21.4f
        0x41d40000    # 26.5f
        0x420a6666    # 34.6f
    .end array-data

    :array_e
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_f
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_10
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
    .end array-data

    :array_11
    .array-data 4
        0x41400000    # 12.0f
        0x42380000    # 46.0f
        0x40e00000    # 7.0f
        0x42200000    # 40.0f
        0x41880000    # 17.0f
        0x42200000    # 40.0f
    .end array-data

    :array_12
    .array-data 4
        0x41a00000    # 20.0f
        0x41b00000    # 22.0f
        0x41e00000    # 28.0f
        0x41b00000    # 22.0f
    .end array-data

    :array_13
    .array-data 4
        0x420c0000    # 35.0f
        0x41b00000    # 22.0f
        0x41d40000    # 26.5f
        0x41766666    # 15.4f
        0x41d40000    # 26.5f
        0x41e4cccd    # 28.6f
    .end array-data

    :array_14
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_15
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_16
    .array-data 4
        0x41a00000    # 20.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42300000    # 44.0f
    .end array-data

    :array_17
    .array-data 4
        0x41400000    # 12.0f
        0x42480000    # 50.0f
        0x40e00000    # 7.0f
        0x42300000    # 44.0f
        0x41880000    # 17.0f
        0x42300000    # 44.0f
    .end array-data

    :array_18
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_19
    .array-data 4
        0x420c0000    # 35.0f
        0x41d00000    # 26.0f
        0x41d40000    # 26.5f
        0x419b3333    # 19.4f
        0x41d40000    # 26.5f
        0x42026666    # 32.6f
    .end array-data

    :array_1a
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41800000    # 16.0f
    .end array-data

    :array_1b
    .array-data 4
        0x41300000    # 11.0f
        0x41800000    # 16.0f
        0x41e80000    # 29.0f
        0x41800000    # 16.0f
    .end array-data

    :array_1c
    .array-data 4
        0x40800000    # 4.0f
        0x41800000    # 16.0f
        0x41480000    # 12.5f
        0x41166666    # 9.4f
        0x41480000    # 12.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_1d
    .array-data 4
        0x42100000    # 36.0f
        0x41800000    # 16.0f
        0x41dc0000    # 27.5f
        0x41166666    # 9.4f
        0x41dc0000    # 27.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_1e
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x42180000    # 38.0f
    .end array-data

    :array_1f
    .array-data 4
        0x41400000    # 12.0f
        0x42300000    # 44.0f
        0x40e00000    # 7.0f
        0x42180000    # 38.0f
        0x41880000    # 17.0f
        0x42180000    # 38.0f
    .end array-data

    :array_20
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_21
    .array-data 4
        0x41300000    # 11.0f
        0x41a00000    # 20.0f
        0x41e80000    # 29.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_22
    .array-data 4
        0x40800000    # 4.0f
        0x41a00000    # 20.0f
        0x41480000    # 12.5f
        0x41566666    # 13.4f
        0x41480000    # 12.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_23
    .array-data 4
        0x42100000    # 36.0f
        0x41a00000    # 20.0f
        0x41dc0000    # 27.5f
        0x41566666    # 13.4f
        0x41dc0000    # 27.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_24
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42280000    # 42.0f
    .end array-data

    :array_25
    .array-data 4
        0x41400000    # 12.0f
        0x42400000    # 48.0f
        0x40e00000    # 7.0f
        0x42280000    # 42.0f
        0x41880000    # 17.0f
        0x42280000    # 42.0f
    .end array-data

    :array_26
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41900000    # 18.0f
    .end array-data

    :array_27
    .array-data 4
        0x41300000    # 11.0f
        0x41900000    # 18.0f
        0x41e80000    # 29.0f
        0x41900000    # 18.0f
    .end array-data

    :array_28
    .array-data 4
        0x40800000    # 4.0f
        0x41900000    # 18.0f
        0x41480000    # 12.5f
        0x41366666    # 11.4f
        0x41480000    # 12.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_29
    .array-data 4
        0x42100000    # 36.0f
        0x41900000    # 18.0f
        0x41dc0000    # 27.5f
        0x41366666    # 11.4f
        0x41dc0000    # 27.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_2a
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
    .end array-data

    :array_2b
    .array-data 4
        0x41400000    # 12.0f
        0x42380000    # 46.0f
        0x40e00000    # 7.0f
        0x42200000    # 40.0f
        0x41880000    # 17.0f
        0x42200000    # 40.0f
    .end array-data

    :array_2c
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
    .end array-data

    :array_2d
    .array-data 4
        0x420c0000    # 35.0f
        0x41800000    # 16.0f
        0x41d40000    # 26.5f
        0x41166666    # 9.4f
        0x41d40000    # 26.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_2e
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41400000    # 12.0f
        0x41e00000    # 28.0f
        0x41400000    # 12.0f
        0x42100000    # 36.0f
    .end array-data

    :array_2f
    .array-data 4
        0x41400000    # 12.0f
        0x42280000    # 42.0f
        0x40e00000    # 7.0f
        0x42100000    # 36.0f
        0x41880000    # 17.0f
        0x42100000    # 36.0f
    .end array-data

    :array_30
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41900000    # 18.0f
        0x41400000    # 12.0f
        0x41900000    # 18.0f
    .end array-data

    :array_31
    .array-data 4
        0x40a00000    # 5.0f
        0x41900000    # 18.0f
        0x41580000    # 13.5f
        0x41366666    # 11.4f
        0x41580000    # 13.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_32
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x42180000    # 38.0f
    .end array-data

    :array_33
    .array-data 4
        0x41400000    # 12.0f
        0x42300000    # 44.0f
        0x40e00000    # 7.0f
        0x42180000    # 38.0f
        0x41880000    # 17.0f
        0x42180000    # 38.0f
    .end array-data

    :array_34
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_35
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_36
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41400000    # 12.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_37
    .array-data 4
        0x40a00000    # 5.0f
        0x41d00000    # 26.0f
        0x41580000    # 13.5f
        0x419b3333    # 19.4f
        0x41580000    # 13.5f
        0x42026666    # 32.6f
    .end array-data

    :array_38
    .array-data 4
        0x41a00000    # 20.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42400000    # 48.0f
    .end array-data

    :array_39
    .array-data 4
        0x41400000    # 12.0f
        0x42580000    # 54.0f
        0x40e00000    # 7.0f
        0x42400000    # 48.0f
        0x41880000    # 17.0f
        0x42400000    # 48.0f
    .end array-data

    :array_3a
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_3b
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_3c
    .array-data 4
        0x41a00000    # 20.0f
        0x41900000    # 18.0f
        0x41400000    # 12.0f
        0x41900000    # 18.0f
    .end array-data

    :array_3d
    .array-data 4
        0x40a00000    # 5.0f
        0x41900000    # 18.0f
        0x41580000    # 13.5f
        0x41366666    # 11.4f
        0x41580000    # 13.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_3e
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_3f
    .array-data 4
        0x420c0000    # 35.0f
        0x41d00000    # 26.0f
        0x41d40000    # 26.5f
        0x419b3333    # 19.4f
        0x41d40000    # 26.5f
        0x42026666    # 32.6f
    .end array-data

    :array_40
    .array-data 4
        0x41a00000    # 20.0f
        0x42180000    # 38.0f
        0x41e00000    # 28.0f
        0x42180000    # 38.0f
        0x41e00000    # 28.0f
        0x42380000    # 46.0f
    .end array-data

    :array_41
    .array-data 4
        0x41e00000    # 28.0f
        0x42500000    # 52.0f
        0x41b80000    # 23.0f
        0x42380000    # 46.0f
        0x42040000    # 33.0f
        0x42380000    # 46.0f
    .end array-data

    :array_42
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_43
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_44
    .array-data 4
        0x41a00000    # 20.0f
        0x41b00000    # 22.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
    .end array-data

    :array_45
    .array-data 4
        0x40a00000    # 5.0f
        0x41b00000    # 22.0f
        0x41580000    # 13.5f
        0x41766666    # 15.4f
        0x41580000    # 13.5f
        0x41e4cccd    # 28.6f
    .end array-data

    :array_46
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41e00000    # 28.0f
        0x42080000    # 34.0f
        0x41e00000    # 28.0f
        0x42280000    # 42.0f
    .end array-data

    :array_47
    .array-data 4
        0x41e00000    # 28.0f
        0x42400000    # 48.0f
        0x41b80000    # 23.0f
        0x42280000    # 42.0f
        0x42040000    # 33.0f
        0x42280000    # 42.0f
    .end array-data

    :array_48
    .array-data 4
        0x41000000    # 8.0f
        0x41200000    # 10.0f
        0x41000000    # 8.0f
        0x41633333    # 14.2f
    .end array-data

    :array_49
    .array-data 4
        0x41000000    # 8.0f
        0x41933333    # 18.4f
        0x41000000    # 8.0f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_4a
    .array-data 4
        0x41000000    # 8.0f
        0x41d66666    # 26.8f
        0x41000000    # 8.0f
        0x41f80000    # 31.0f
    .end array-data

    :array_4b
    .array-data 4
        0x41000000    # 8.0f
        0x420ccccd    # 35.2f
        0x41000000    # 8.0f
        0x421d999a    # 39.4f
    .end array-data

    :array_4c
    .array-data 4
        0x41000000    # 8.0f
        0x422e6666    # 43.6f
        0x41000000    # 8.0f
        0x423f3333    # 47.8f
    .end array-data

    :array_4d
    .array-data 4
        0x42000000    # 32.0f
        0x41200000    # 10.0f
        0x42000000    # 32.0f
        0x41633333    # 14.2f
    .end array-data

    :array_4e
    .array-data 4
        0x42000000    # 32.0f
        0x41933333    # 18.4f
        0x42000000    # 32.0f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_4f
    .array-data 4
        0x42000000    # 32.0f
        0x41d66666    # 26.8f
        0x42000000    # 32.0f
        0x41f80000    # 31.0f
    .end array-data

    :array_50
    .array-data 4
        0x42000000    # 32.0f
        0x420ccccd    # 35.2f
        0x42000000    # 32.0f
        0x421d999a    # 39.4f
    .end array-data

    :array_51
    .array-data 4
        0x42000000    # 32.0f
        0x422e6666    # 43.6f
        0x42000000    # 32.0f
        0x423f3333    # 47.8f
    .end array-data

    :array_52
    .array-data 4
        0x41f00000    # 30.0f
        0x42200000    # 40.0f
        0x41f00000    # 30.0f
        0x41900000    # 18.0f
    .end array-data

    :array_53
    .array-data 4
        0x41f00000    # 30.0f
        0x41300000    # 11.0f
        0x41c40000    # 24.5f
        0x41900000    # 18.0f
        0x420e0000    # 35.5f
        0x41900000    # 18.0f
    .end array-data

    :array_54
    .array-data 4
        0x41500000    # 13.0f
        0x42480000    # 50.0f
        0x41500000    # 13.0f
        0x41700000    # 15.0f
    .end array-data

    :array_55
    .array-data 4
        0x41500000    # 13.0f
        0x40e00000    # 7.0f
        0x40cccccd    # 6.4f
        0x41780000    # 15.5f
        0x419ccccd    # 19.6f
        0x41780000    # 15.5f
    .end array-data

    :array_56
    .array-data 4
        0x41d80000    # 27.0f
        0x42480000    # 50.0f
        0x41d80000    # 27.0f
        0x41700000    # 15.0f
    .end array-data

    :array_57
    .array-data 4
        0x41d80000    # 27.0f
        0x40e00000    # 7.0f
        0x41a33333    # 20.4f
        0x41780000    # 15.5f
        0x42066666    # 33.6f
        0x41780000    # 15.5f
    .end array-data

    :array_58
    .array-data 4
        0x41e00000    # 28.0f
        0x42440000    # 49.0f
        0x41e00000    # 28.0f
        0x41b00000    # 22.0f
        0x41a00000    # 20.0f
        0x41300000    # 11.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
        0x41400000    # 12.0f
        0x42300000    # 44.0f
    .end array-data

    :array_59
    .array-data 4
        0x41400000    # 12.0f
        0x424c0000    # 51.0f
        0x40accccd    # 5.4f
        0x422a0000    # 42.5f
        0x4194cccd    # 18.6f
        0x422a0000    # 42.5f
    .end array-data

    :array_5a
    .array-data 4
        0x41400000    # 12.0f
        0x42440000    # 49.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
        0x41a00000    # 20.0f
        0x41300000    # 11.0f
        0x41e00000    # 28.0f
        0x41b00000    # 22.0f
        0x41e00000    # 28.0f
        0x42300000    # 44.0f
    .end array-data

    :array_5b
    .array-data 4
        0x41e00000    # 28.0f
        0x424c0000    # 51.0f
        0x41ab3333    # 21.4f
        0x422a0000    # 42.5f
        0x420a6666    # 34.6f
        0x422a0000    # 42.5f
    .end array-data

    :array_5c
    .array-data 4
        0x41a00000    # 20.0f
        0x42440000    # 49.0f
        0x41a00000    # 20.0f
        0x41d80000    # 27.0f
        0x41e80000    # 29.0f
        0x41d80000    # 27.0f
    .end array-data

    :array_5d
    .array-data 4
        0x42100000    # 36.0f
        0x41d80000    # 27.0f
        0x41dc0000    # 27.5f
        0x41a33333    # 20.4f
        0x41dc0000    # 27.5f
        0x42066666    # 33.6f
    .end array-data

    :array_5e
    .array-data 4
        0x41a00000    # 20.0f
        0x42440000    # 49.0f
        0x41a00000    # 20.0f
        0x41d80000    # 27.0f
        0x41300000    # 11.0f
        0x41d80000    # 27.0f
    .end array-data

    :array_5f
    .array-data 4
        0x40800000    # 4.0f
        0x41d80000    # 27.0f
        0x41480000    # 12.5f
        0x41a33333    # 20.4f
        0x41480000    # 12.5f
        0x42066666    # 33.6f
    .end array-data

    :array_60
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_61
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_62
    .array-data 4
        0x41000000    # 8.0f
        0x41200000    # 10.0f
        0x41000000    # 8.0f
        0x41633333    # 14.2f
    .end array-data

    :array_63
    .array-data 4
        0x41000000    # 8.0f
        0x41933333    # 18.4f
        0x41000000    # 8.0f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_64
    .array-data 4
        0x41000000    # 8.0f
        0x41d66666    # 26.8f
        0x41000000    # 8.0f
        0x41f80000    # 31.0f
    .end array-data

    :array_65
    .array-data 4
        0x41000000    # 8.0f
        0x420ccccd    # 35.2f
        0x41000000    # 8.0f
        0x421d999a    # 39.4f
    .end array-data

    :array_66
    .array-data 4
        0x41000000    # 8.0f
        0x422e6666    # 43.6f
        0x41000000    # 8.0f
        0x423f3333    # 47.8f
    .end array-data

    :array_67
    .array-data 4
        0x42000000    # 32.0f
        0x41200000    # 10.0f
        0x42000000    # 32.0f
        0x41633333    # 14.2f
    .end array-data

    :array_68
    .array-data 4
        0x42000000    # 32.0f
        0x41933333    # 18.4f
        0x42000000    # 32.0f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_69
    .array-data 4
        0x42000000    # 32.0f
        0x41d66666    # 26.8f
        0x42000000    # 32.0f
        0x41f80000    # 31.0f
    .end array-data

    :array_6a
    .array-data 4
        0x42000000    # 32.0f
        0x420ccccd    # 35.2f
        0x42000000    # 32.0f
        0x421d999a    # 39.4f
    .end array-data

    :array_6b
    .array-data 4
        0x42000000    # 32.0f
        0x422e6666    # 43.6f
        0x42000000    # 32.0f
        0x423f3333    # 47.8f
    .end array-data

    :array_6c
    .array-data 4
        0x41f00000    # 30.0f
        0x42200000    # 40.0f
        0x41f00000    # 30.0f
        0x41900000    # 18.0f
    .end array-data

    :array_6d
    .array-data 4
        0x41f00000    # 30.0f
        0x41300000    # 11.0f
        0x41c40000    # 24.5f
        0x41900000    # 18.0f
        0x420e0000    # 35.5f
        0x41900000    # 18.0f
    .end array-data

    :array_6e
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41a00000    # 20.0f
        0x41400000    # 12.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_6f
    .array-data 4
        0x40a00000    # 5.0f
        0x41a00000    # 20.0f
        0x41580000    # 13.5f
        0x41566666    # 13.4f
        0x41580000    # 13.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_70
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41e00000    # 28.0f
        0x42000000    # 32.0f
        0x41e00000    # 28.0f
        0x42200000    # 40.0f
    .end array-data

    :array_71
    .array-data 4
        0x41e00000    # 28.0f
        0x42380000    # 46.0f
        0x41b80000    # 23.0f
        0x42200000    # 40.0f
        0x42040000    # 33.0f
        0x42200000    # 40.0f
    .end array-data

    :array_72
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_73
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_74
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_75
    .array-data 4
        0x420c0000    # 35.0f
        0x41d00000    # 26.0f
        0x41d40000    # 26.5f
        0x419b3333    # 19.4f
        0x41d40000    # 26.5f
        0x42026666    # 32.6f
    .end array-data

    :array_76
    .array-data 4
        0x41a00000    # 20.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42400000    # 48.0f
    .end array-data

    :array_77
    .array-data 4
        0x41400000    # 12.0f
        0x42580000    # 54.0f
        0x40e00000    # 7.0f
        0x42400000    # 48.0f
        0x41880000    # 17.0f
        0x42400000    # 48.0f
    .end array-data

    :array_78
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_79
    .array-data 4
        0x41300000    # 11.0f
        0x41a00000    # 20.0f
        0x41e80000    # 29.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_7a
    .array-data 4
        0x40800000    # 4.0f
        0x41a00000    # 20.0f
        0x41480000    # 12.5f
        0x41566666    # 13.4f
        0x41480000    # 12.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_7b
    .array-data 4
        0x42100000    # 36.0f
        0x41a00000    # 20.0f
        0x41dc0000    # 27.5f
        0x41566666    # 13.4f
        0x41dc0000    # 27.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_7c
    .array-data 4
        0x41a00000    # 20.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42300000    # 44.0f
    .end array-data

    :array_7d
    .array-data 4
        0x41400000    # 12.0f
        0x42480000    # 50.0f
        0x40e00000    # 7.0f
        0x42300000    # 44.0f
        0x41880000    # 17.0f
        0x42300000    # 44.0f
    .end array-data

    :array_7e
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
    .end array-data

    :array_7f
    .array-data 4
        0x420c0000    # 35.0f
        0x41800000    # 16.0f
        0x41d40000    # 26.5f
        0x41166666    # 9.4f
        0x41d40000    # 26.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_80
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
    .end array-data

    :array_81
    .array-data 4
        0x41400000    # 12.0f
        0x42380000    # 46.0f
        0x40e00000    # 7.0f
        0x42200000    # 40.0f
        0x41880000    # 17.0f
        0x42200000    # 40.0f
    .end array-data

    :array_82
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_83
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_84
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41400000    # 12.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_85
    .array-data 4
        0x40a00000    # 5.0f
        0x41d00000    # 26.0f
        0x41580000    # 13.5f
        0x419b3333    # 19.4f
        0x41580000    # 13.5f
        0x42026666    # 32.6f
    .end array-data

    :array_86
    .array-data 4
        0x41a00000    # 20.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42400000    # 48.0f
    .end array-data

    :array_87
    .array-data 4
        0x41400000    # 12.0f
        0x42580000    # 54.0f
        0x40e00000    # 7.0f
        0x42400000    # 48.0f
        0x41880000    # 17.0f
        0x42400000    # 48.0f
    .end array-data

    :array_88
    .array-data 4
        0x41000000    # 8.0f
        0x41200000    # 10.0f
        0x41000000    # 8.0f
        0x41633333    # 14.2f
    .end array-data

    :array_89
    .array-data 4
        0x41000000    # 8.0f
        0x41933333    # 18.4f
        0x41000000    # 8.0f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_8a
    .array-data 4
        0x41000000    # 8.0f
        0x41d66666    # 26.8f
        0x41000000    # 8.0f
        0x41f80000    # 31.0f
    .end array-data

    :array_8b
    .array-data 4
        0x41000000    # 8.0f
        0x420ccccd    # 35.2f
        0x41000000    # 8.0f
        0x421d999a    # 39.4f
    .end array-data

    :array_8c
    .array-data 4
        0x41000000    # 8.0f
        0x422e6666    # 43.6f
        0x41000000    # 8.0f
        0x423f3333    # 47.8f
    .end array-data

    :array_8d
    .array-data 4
        0x42000000    # 32.0f
        0x41200000    # 10.0f
        0x42000000    # 32.0f
        0x41633333    # 14.2f
    .end array-data

    :array_8e
    .array-data 4
        0x42000000    # 32.0f
        0x41933333    # 18.4f
        0x42000000    # 32.0f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_8f
    .array-data 4
        0x42000000    # 32.0f
        0x41d66666    # 26.8f
        0x42000000    # 32.0f
        0x41f80000    # 31.0f
    .end array-data

    :array_90
    .array-data 4
        0x42000000    # 32.0f
        0x420ccccd    # 35.2f
        0x42000000    # 32.0f
        0x421d999a    # 39.4f
    .end array-data

    :array_91
    .array-data 4
        0x42000000    # 32.0f
        0x422e6666    # 43.6f
        0x42000000    # 32.0f
        0x423f3333    # 47.8f
    .end array-data

    :array_92
    .array-data 4
        0x41f00000    # 30.0f
        0x42200000    # 40.0f
        0x41f00000    # 30.0f
        0x41900000    # 18.0f
    .end array-data

    :array_93
    .array-data 4
        0x41f00000    # 30.0f
        0x41300000    # 11.0f
        0x41c40000    # 24.5f
        0x41900000    # 18.0f
        0x420e0000    # 35.5f
        0x41900000    # 18.0f
    .end array-data

    :array_94
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41900000    # 18.0f
        0x41400000    # 12.0f
        0x41900000    # 18.0f
    .end array-data

    :array_95
    .array-data 4
        0x40a00000    # 5.0f
        0x41900000    # 18.0f
        0x41580000    # 13.5f
        0x41366666    # 11.4f
        0x41580000    # 13.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_96
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41e00000    # 28.0f
        0x42080000    # 34.0f
        0x41e00000    # 28.0f
        0x42280000    # 42.0f
    .end array-data

    :array_97
    .array-data 4
        0x41e00000    # 28.0f
        0x42400000    # 48.0f
        0x41b80000    # 23.0f
        0x42280000    # 42.0f
        0x42040000    # 33.0f
        0x42280000    # 42.0f
    .end array-data

    :array_98
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_99
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_9a
    .array-data 4
        0x41a00000    # 20.0f
        0x41c00000    # 24.0f
        0x41e00000    # 28.0f
        0x41c00000    # 24.0f
    .end array-data

    :array_9b
    .array-data 4
        0x420c0000    # 35.0f
        0x41c00000    # 24.0f
        0x41d40000    # 26.5f
        0x418b3333    # 17.4f
        0x41d40000    # 26.5f
        0x41f4cccd    # 30.6f
    .end array-data

    :array_9c
    .array-data 4
        0x41a00000    # 20.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42300000    # 44.0f
    .end array-data

    :array_9d
    .array-data 4
        0x41400000    # 12.0f
        0x42480000    # 50.0f
        0x40e00000    # 7.0f
        0x42300000    # 44.0f
        0x41880000    # 17.0f
        0x42300000    # 44.0f
    .end array-data

    :array_9e
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41900000    # 18.0f
    .end array-data

    :array_9f
    .array-data 4
        0x41300000    # 11.0f
        0x41900000    # 18.0f
        0x41e80000    # 29.0f
        0x41900000    # 18.0f
    .end array-data

    :array_a0
    .array-data 4
        0x40800000    # 4.0f
        0x41900000    # 18.0f
        0x41480000    # 12.5f
        0x41366666    # 11.4f
        0x41480000    # 12.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_a1
    .array-data 4
        0x42100000    # 36.0f
        0x41900000    # 18.0f
        0x41dc0000    # 27.5f
        0x41366666    # 11.4f
        0x41dc0000    # 27.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_a2
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42280000    # 42.0f
    .end array-data

    :array_a3
    .array-data 4
        0x41400000    # 12.0f
        0x42400000    # 48.0f
        0x40e00000    # 7.0f
        0x42280000    # 42.0f
        0x41880000    # 17.0f
        0x42280000    # 42.0f
    .end array-data

    :array_a4
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41600000    # 14.0f
        0x41e00000    # 28.0f
        0x41600000    # 14.0f
    .end array-data

    :array_a5
    .array-data 4
        0x420c0000    # 35.0f
        0x41600000    # 14.0f
        0x41d40000    # 26.5f
        0x40eccccd    # 7.4f
        0x41d40000    # 26.5f
        0x41a4cccd    # 20.6f
    .end array-data

    :array_a6
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42280000    # 42.0f
    .end array-data

    :array_a7
    .array-data 4
        0x41400000    # 12.0f
        0x42400000    # 48.0f
        0x40e00000    # 7.0f
        0x42280000    # 42.0f
        0x41880000    # 17.0f
        0x42280000    # 42.0f
    .end array-data

    :array_a8
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_a9
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_aa
    .array-data 4
        0x41a00000    # 20.0f
        0x41b00000    # 22.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
    .end array-data

    :array_ab
    .array-data 4
        0x40a00000    # 5.0f
        0x41b00000    # 22.0f
        0x41580000    # 13.5f
        0x41766666    # 15.4f
        0x41580000    # 13.5f
        0x41e4cccd    # 28.6f
    .end array-data

    :array_ac
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42080000    # 34.0f
    .end array-data

    :array_ad
    .array-data 4
        0x40a00000    # 5.0f
        0x42080000    # 34.0f
        0x41580000    # 13.5f
        0x41db3333    # 27.4f
        0x41580000    # 13.5f
        0x42226666    # 40.6f
    .end array-data

    :array_ae
    .array-data 4
        0x41d00000    # 26.0f
        0x42480000    # 50.0f
        0x41d00000    # 26.0f
        0x41800000    # 16.0f
        0x41400000    # 12.0f
        0x41800000    # 16.0f
    .end array-data

    :array_af
    .array-data 4
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x41580000    # 13.5f
        0x41166666    # 9.4f
        0x41580000    # 13.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_b0
    .array-data 4
        0x41d00000    # 26.0f
        0x41f00000    # 30.0f
        0x41800000    # 16.0f
        0x41f00000    # 30.0f
        0x41800000    # 16.0f
        0x42180000    # 38.0f
    .end array-data

    :array_b1
    .array-data 4
        0x41800000    # 16.0f
        0x42300000    # 44.0f
        0x41300000    # 11.0f
        0x42180000    # 38.0f
        0x41a80000    # 21.0f
        0x42180000    # 38.0f
    .end array-data

    :array_b2
    .array-data 4
        0x42080000    # 34.0f
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x42480000    # 50.0f
    .end array-data

    :array_b3
    .array-data 4
        0x41000000    # 8.0f
        0x41700000    # 15.0f
        0x41000000    # 8.0f
        0x42300000    # 44.0f
        0x41500000    # 13.0f
        0x42440000    # 49.0f
    .end array-data

    :array_b4
    .array-data 4
        0x41b00000    # 22.0f
        0x42480000    # 50.0f
        0x41b00000    # 22.0f
        0x41700000    # 15.0f
    .end array-data

    :array_b5
    .array-data 4
        0x41b00000    # 22.0f
        0x40e00000    # 7.0f
        0x41766666    # 15.4f
        0x41780000    # 15.5f
        0x41e4cccd    # 28.6f
        0x41780000    # 15.5f
    .end array-data

    :array_b6
    .array-data 4
        0x41b00000    # 22.0f
        0x41b00000    # 22.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
    .end array-data

    :array_b7
    .array-data 4
        0x40a00000    # 5.0f
        0x41b00000    # 22.0f
        0x41580000    # 13.5f
        0x41766666    # 15.4f
        0x41580000    # 13.5f
        0x41e4cccd    # 28.6f
    .end array-data

    :array_b8
    .array-data 4
        0x41b00000    # 22.0f
        0x42080000    # 34.0f
        0x41f00000    # 30.0f
        0x42080000    # 34.0f
        0x41f00000    # 30.0f
        0x42280000    # 42.0f
    .end array-data

    :array_b9
    .array-data 4
        0x41f00000    # 30.0f
        0x42400000    # 48.0f
        0x41c80000    # 25.0f
        0x42280000    # 42.0f
        0x420c0000    # 35.0f
        0x42280000    # 42.0f
    .end array-data

    :array_ba
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41800000    # 16.0f
        0x41400000    # 12.0f
        0x41800000    # 16.0f
    .end array-data

    :array_bb
    .array-data 4
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x41580000    # 13.5f
        0x41166666    # 9.4f
        0x41580000    # 13.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_bc
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
        0x42100000    # 36.0f
    .end array-data

    :array_bd
    .array-data 4
        0x41e00000    # 28.0f
        0x42280000    # 42.0f
        0x41b80000    # 23.0f
        0x42100000    # 36.0f
        0x42040000    # 33.0f
        0x42100000    # 36.0f
    .end array-data

    :array_be
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
    .end array-data

    :array_bf
    .array-data 4
        0x420c0000    # 35.0f
        0x41800000    # 16.0f
        0x41d40000    # 26.5f
        0x41166666    # 9.4f
        0x41d40000    # 26.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_c0
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41400000    # 12.0f
        0x41e00000    # 28.0f
        0x41400000    # 12.0f
        0x42100000    # 36.0f
    .end array-data

    :array_c1
    .array-data 4
        0x41400000    # 12.0f
        0x42280000    # 42.0f
        0x40e00000    # 7.0f
        0x42100000    # 36.0f
        0x41880000    # 17.0f
        0x42100000    # 36.0f
    .end array-data

    :array_c2
    .array-data 4
        0x41600000    # 14.0f
        0x42480000    # 50.0f
        0x41600000    # 14.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
    .end array-data

    :array_c3
    .array-data 4
        0x420c0000    # 35.0f
        0x41800000    # 16.0f
        0x41d40000    # 26.5f
        0x41166666    # 9.4f
        0x41d40000    # 26.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_c4
    .array-data 4
        0x41600000    # 14.0f
        0x41e00000    # 28.0f
        0x41c00000    # 24.0f
        0x41e00000    # 28.0f
        0x41c00000    # 24.0f
        0x42100000    # 36.0f
    .end array-data

    :array_c5
    .array-data 4
        0x41c00000    # 24.0f
        0x42280000    # 42.0f
        0x41980000    # 19.0f
        0x42100000    # 36.0f
        0x41e80000    # 29.0f
        0x42100000    # 36.0f
    .end array-data

    :array_c6
    .array-data 4
        0x40c00000    # 6.0f
        0x41900000    # 18.0f
        0x40c00000    # 6.0f
        0x42480000    # 50.0f
    .end array-data

    :array_c7
    .array-data 4
        0x41d00000    # 26.0f
        0x42480000    # 50.0f
        0x41d00000    # 26.0f
        0x41800000    # 16.0f
        0x41400000    # 12.0f
        0x41800000    # 16.0f
    .end array-data

    :array_c8
    .array-data 4
        0x40a00000    # 5.0f
        0x41800000    # 16.0f
        0x41580000    # 13.5f
        0x41166666    # 9.4f
        0x41580000    # 13.5f
        0x41b4cccd    # 22.6f
    .end array-data

    :array_c9
    .array-data 4
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
        0x41e00000    # 28.0f
        0x41800000    # 16.0f
        0x42100000    # 36.0f
    .end array-data

    :array_ca
    .array-data 4
        0x41800000    # 16.0f
        0x42280000    # 42.0f
        0x41300000    # 11.0f
        0x42100000    # 36.0f
        0x41a80000    # 21.0f
        0x42100000    # 36.0f
    .end array-data

    :array_cb
    .array-data 4
        0x42080000    # 34.0f
        0x41900000    # 18.0f
        0x42080000    # 34.0f
        0x42480000    # 50.0f
    .end array-data

    :array_cc
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_cd
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_ce
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42280000    # 42.0f
    .end array-data

    :array_cf
    .array-data 4
        0x41400000    # 12.0f
        0x42400000    # 48.0f
        0x40e00000    # 7.0f
        0x42280000    # 42.0f
        0x41880000    # 17.0f
        0x42280000    # 42.0f
    .end array-data

    :array_d0
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
        0x42200000    # 40.0f
    .end array-data

    :array_d1
    .array-data 4
        0x41f00000    # 30.0f
        0x42380000    # 46.0f
        0x41c80000    # 25.0f
        0x421e0000    # 39.5f
        0x420c0000    # 35.0f
        0x421e0000    # 39.5f
    .end array-data

    :array_d2
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_d3
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_d4
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
        0x42200000    # 40.0f
    .end array-data

    :array_d5
    .array-data 4
        0x41f00000    # 30.0f
        0x42380000    # 46.0f
        0x41c80000    # 25.0f
        0x421e0000    # 39.5f
        0x420c0000    # 35.0f
        0x421e0000    # 39.5f
    .end array-data

    :array_d6
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_d7
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_d8
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41200000    # 10.0f
        0x41f00000    # 30.0f
        0x41200000    # 10.0f
        0x42280000    # 42.0f
    .end array-data

    :array_d9
    .array-data 4
        0x41200000    # 10.0f
        0x42400000    # 48.0f
        0x40a00000    # 5.0f
        0x42260000    # 41.5f
        0x41700000    # 15.0f
        0x42260000    # 41.5f
    .end array-data

    :array_da
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_db
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_dc
    .array-data 4
        0x41a00000    # 20.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42300000    # 44.0f
    .end array-data

    :array_dd
    .array-data 4
        0x41400000    # 12.0f
        0x42480000    # 50.0f
        0x40e00000    # 7.0f
        0x42300000    # 44.0f
        0x41880000    # 17.0f
        0x42300000    # 44.0f
    .end array-data

    :array_de
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_df
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_e0
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_e1
    .array-data 4
        0x420c0000    # 35.0f
        0x41f00000    # 30.0f
        0x41d40000    # 26.5f
        0x41bb3333    # 23.4f
        0x41d40000    # 26.5f
        0x42126666    # 36.6f
    .end array-data

    :array_e2
    .array-data 4
        0x41a00000    # 20.0f
        0x41a00000    # 20.0f
        0x41400000    # 12.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_e3
    .array-data 4
        0x40a00000    # 5.0f
        0x41a00000    # 20.0f
        0x41580000    # 13.5f
        0x41566666    # 13.4f
        0x41580000    # 13.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_e4
    .array-data 4
        0x41a00000    # 20.0f
        0x42180000    # 38.0f
        0x41e00000    # 28.0f
        0x42180000    # 38.0f
        0x41e00000    # 28.0f
        0x42380000    # 46.0f
    .end array-data

    :array_e5
    .array-data 4
        0x41e00000    # 28.0f
        0x42500000    # 52.0f
        0x41b80000    # 23.0f
        0x42380000    # 46.0f
        0x42040000    # 33.0f
        0x42380000    # 46.0f
    .end array-data

    :array_e6
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_e7
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_e8
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_e9
    .array-data 4
        0x40a00000    # 5.0f
        0x41f00000    # 30.0f
        0x41580000    # 13.5f
        0x41bb3333    # 23.4f
        0x41580000    # 13.5f
        0x42126666    # 36.6f
    .end array-data

    :array_ea
    .array-data 4
        0x41a00000    # 20.0f
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_eb
    .array-data 4
        0x420c0000    # 35.0f
        0x41a00000    # 20.0f
        0x41d40000    # 26.5f
        0x41566666    # 13.4f
        0x41d40000    # 26.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_ec
    .array-data 4
        0x41a00000    # 20.0f
        0x42180000    # 38.0f
        0x41400000    # 12.0f
        0x42180000    # 38.0f
        0x41400000    # 12.0f
        0x42380000    # 46.0f
    .end array-data

    :array_ed
    .array-data 4
        0x41400000    # 12.0f
        0x42500000    # 52.0f
        0x40e00000    # 7.0f
        0x42380000    # 46.0f
        0x41880000    # 17.0f
        0x42380000    # 46.0f
    .end array-data

    :array_ee
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_ef
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_f0
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42000000    # 32.0f
    .end array-data

    :array_f1
    .array-data 4
        0x40a00000    # 5.0f
        0x42000000    # 32.0f
        0x41580000    # 13.5f
        0x41cb3333    # 25.4f
        0x41580000    # 13.5f
        0x421a6666    # 38.6f
    .end array-data

    :array_f2
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41e00000    # 28.0f
        0x42000000    # 32.0f
    .end array-data

    :array_f3
    .array-data 4
        0x420c0000    # 35.0f
        0x42000000    # 32.0f
        0x41d40000    # 26.5f
        0x41cb3333    # 25.4f
        0x41d40000    # 26.5f
        0x421a6666    # 38.6f
    .end array-data

    :array_f4
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_f5
    .array-data 4
        0x41300000    # 11.0f
        0x41d00000    # 26.0f
        0x41e80000    # 29.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_f6
    .array-data 4
        0x40800000    # 4.0f
        0x41d00000    # 26.0f
        0x41480000    # 12.5f
        0x419b3333    # 19.4f
        0x41480000    # 12.5f
        0x42026666    # 32.6f
    .end array-data

    :array_f7
    .array-data 4
        0x42100000    # 36.0f
        0x41d00000    # 26.0f
        0x41dc0000    # 27.5f
        0x419b3333    # 19.4f
        0x41dc0000    # 27.5f
        0x42026666    # 32.6f
    .end array-data

    :array_f8
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_f9
    .array-data 4
        0x41300000    # 11.0f
        0x41a00000    # 20.0f
        0x41e80000    # 29.0f
        0x41a00000    # 20.0f
    .end array-data

    :array_fa
    .array-data 4
        0x40800000    # 4.0f
        0x41a00000    # 20.0f
        0x41480000    # 12.5f
        0x41566666    # 13.4f
        0x41480000    # 12.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_fb
    .array-data 4
        0x42100000    # 36.0f
        0x41a00000    # 20.0f
        0x41dc0000    # 27.5f
        0x41566666    # 13.4f
        0x41dc0000    # 27.5f
        0x41d4cccd    # 26.6f
    .end array-data

    :array_fc
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_fd
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_fe
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41200000    # 10.0f
        0x41e00000    # 28.0f
    .end array-data

    :array_ff
    .array-data 4
        0x40400000    # 3.0f
        0x41e00000    # 28.0f
        0x41380000    # 11.5f
        0x41ab3333    # 21.4f
        0x41380000    # 11.5f
        0x420a6666    # 34.6f
    .end array-data

    :array_100
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
    .end array-data

    :array_101
    .array-data 4
        0x42140000    # 37.0f
        0x41e00000    # 28.0f
        0x41e40000    # 28.5f
        0x41ab3333    # 21.4f
        0x41e40000    # 28.5f
        0x420a6666    # 34.6f
    .end array-data

    :array_102
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_103
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_104
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41f00000    # 30.0f
        0x42000000    # 32.0f
    .end array-data

    :array_105
    .array-data 4
        0x42140000    # 37.0f
        0x42000000    # 32.0f
        0x41e40000    # 28.5f
        0x41cb3333    # 25.4f
        0x41e40000    # 28.5f
        0x421a6666    # 38.6f
    .end array-data

    :array_106
    .array-data 4
        0x41a00000    # 20.0f
        0x42440000    # 49.0f
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41300000    # 11.0f
        0x42000000    # 32.0f
    .end array-data

    :array_107
    .array-data 4
        0x40800000    # 4.0f
        0x42000000    # 32.0f
        0x41480000    # 12.5f
        0x41cb3333    # 25.4f
        0x41480000    # 12.5f
        0x421a6666    # 38.6f
    .end array-data

    :array_108
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_109
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_10a
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41200000    # 10.0f
        0x42000000    # 32.0f
    .end array-data

    :array_10b
    .array-data 4
        0x40400000    # 3.0f
        0x42000000    # 32.0f
        0x41380000    # 11.5f
        0x41cb3333    # 25.4f
        0x41380000    # 11.5f
        0x421a6666    # 38.6f
    .end array-data

    :array_10c
    .array-data 4
        0x40e00000    # 7.0f
        0x41700000    # 15.0f
        0x40e00000    # 7.0f
        0x42500000    # 52.0f
    .end array-data

    :array_10d
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_10e
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_10f
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_110
    .array-data 4
        0x40a00000    # 5.0f
        0x41f00000    # 30.0f
        0x41580000    # 13.5f
        0x41bb3333    # 23.4f
        0x41580000    # 13.5f
        0x42126666    # 36.6f
    .end array-data

    :array_111
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_112
    .array-data 4
        0x420c0000    # 35.0f
        0x41f00000    # 30.0f
        0x41d40000    # 26.5f
        0x41bb3333    # 23.4f
        0x41d40000    # 26.5f
        0x42126666    # 36.6f
    .end array-data

    :array_113
    .array-data 4
        0x41a00000    # 20.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42400000    # 48.0f
    .end array-data

    :array_114
    .array-data 4
        0x41400000    # 12.0f
        0x42580000    # 54.0f
        0x40e00000    # 7.0f
        0x42400000    # 48.0f
        0x41880000    # 17.0f
        0x42400000    # 48.0f
    .end array-data

    :array_115
    .array-data 4
        0x41500000    # 13.0f
        0x42480000    # 50.0f
        0x41500000    # 13.0f
        0x41700000    # 15.0f
    .end array-data

    :array_116
    .array-data 4
        0x41500000    # 13.0f
        0x40e00000    # 7.0f
        0x40cccccd    # 6.4f
        0x41780000    # 15.5f
        0x419ccccd    # 19.6f
        0x41780000    # 15.5f
    .end array-data

    :array_117
    .array-data 4
        0x41d80000    # 27.0f
        0x42480000    # 50.0f
        0x41d80000    # 27.0f
        0x41700000    # 15.0f
    .end array-data

    :array_118
    .array-data 4
        0x41d80000    # 27.0f
        0x40e00000    # 7.0f
        0x41a33333    # 20.4f
        0x41780000    # 15.5f
        0x42066666    # 33.6f
        0x41780000    # 15.5f
    .end array-data

    :array_119
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_11a
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_11b
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_11c
    .array-data 4
        0x420c0000    # 35.0f
        0x41d00000    # 26.0f
        0x41d40000    # 26.5f
        0x419b3333    # 19.4f
        0x41d40000    # 26.5f
        0x42026666    # 32.6f
    .end array-data

    :array_11d
    .array-data 4
        0x41a00000    # 20.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42080000    # 34.0f
        0x41400000    # 12.0f
        0x42280000    # 42.0f
    .end array-data

    :array_11e
    .array-data 4
        0x41400000    # 12.0f
        0x42400000    # 48.0f
        0x40e00000    # 7.0f
        0x42280000    # 42.0f
        0x41880000    # 17.0f
        0x42280000    # 42.0f
    .end array-data

    :array_11f
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_120
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_121
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
    .end array-data

    :array_122
    .array-data 4
        0x420c0000    # 35.0f
        0x41e00000    # 28.0f
        0x41d40000    # 26.5f
        0x41ab3333    # 21.4f
        0x41d40000    # 26.5f
        0x420a6666    # 34.6f
    .end array-data

    :array_123
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
    .end array-data

    :array_124
    .array-data 4
        0x41400000    # 12.0f
        0x42380000    # 46.0f
        0x40e00000    # 7.0f
        0x42200000    # 40.0f
        0x41880000    # 17.0f
        0x42200000    # 40.0f
    .end array-data

    :array_125
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_126
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_127
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_128
    .array-data 4
        0x40a00000    # 5.0f
        0x41f00000    # 30.0f
        0x41580000    # 13.5f
        0x41bb3333    # 23.4f
        0x41580000    # 13.5f
        0x42126666    # 36.6f
    .end array-data

    :array_129
    .array-data 4
        0x41a00000    # 20.0f
        0x42200000    # 40.0f
        0x41e00000    # 28.0f
        0x42200000    # 40.0f
        0x41e00000    # 28.0f
        0x42400000    # 48.0f
    .end array-data

    :array_12a
    .array-data 4
        0x41e00000    # 28.0f
        0x42580000    # 54.0f
        0x41b80000    # 23.0f
        0x42400000    # 48.0f
        0x42040000    # 33.0f
        0x42400000    # 48.0f
    .end array-data

    :array_12b
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_12c
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_12d
    .array-data 4
        0x41a00000    # 20.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42100000    # 36.0f
        0x41400000    # 12.0f
        0x42300000    # 44.0f
    .end array-data

    :array_12e
    .array-data 4
        0x41400000    # 12.0f
        0x42480000    # 50.0f
        0x40e00000    # 7.0f
        0x42300000    # 44.0f
        0x41880000    # 17.0f
        0x42300000    # 44.0f
    .end array-data

    :array_12f
    .array-data 4
        0x41500000    # 13.0f
        0x42440000    # 49.0f
        0x41500000    # 13.0f
        0x41900000    # 18.0f
        0x41a00000    # 20.0f
        0x41100000    # 9.0f
        0x41d80000    # 27.0f
        0x41900000    # 18.0f
        0x41d80000    # 27.0f
        0x42280000    # 42.0f
    .end array-data

    :array_130
    .array-data 4
        0x41d80000    # 27.0f
        0x42440000    # 49.0f
        0x41a33333    # 20.4f
        0x42220000    # 40.5f
        0x42066666    # 33.6f
        0x42220000    # 40.5f
    .end array-data

    :array_131
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_132
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_133
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41200000    # 10.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_134
    .array-data 4
        0x40400000    # 3.0f
        0x41f00000    # 30.0f
        0x41380000    # 11.5f
        0x41bb3333    # 23.4f
        0x41380000    # 11.5f
        0x42126666    # 36.6f
    .end array-data

    :array_135
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41f00000    # 30.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_136
    .array-data 4
        0x42140000    # 37.0f
        0x41f00000    # 30.0f
        0x41e40000    # 28.5f
        0x41bb3333    # 23.4f
        0x41e40000    # 28.5f
        0x42126666    # 36.6f
    .end array-data

    :array_137
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_138
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_139
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_13a
    .array-data 4
        0x40a00000    # 5.0f
        0x41f00000    # 30.0f
        0x41580000    # 13.5f
        0x41bb3333    # 23.4f
        0x41580000    # 13.5f
        0x42126666    # 36.6f
    .end array-data

    :array_13b
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41e00000    # 28.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_13c
    .array-data 4
        0x420c0000    # 35.0f
        0x41f00000    # 30.0f
        0x41d40000    # 26.5f
        0x41bb3333    # 23.4f
        0x41d40000    # 26.5f
        0x42126666    # 36.6f
    .end array-data

    :array_13d
    .array-data 4
        0x41400000    # 12.0f
        0x42440000    # 49.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
        0x41a00000    # 20.0f
        0x41300000    # 11.0f
        0x41e00000    # 28.0f
        0x41b00000    # 22.0f
        0x41e00000    # 28.0f
        0x42300000    # 44.0f
    .end array-data

    :array_13e
    .array-data 4
        0x41e00000    # 28.0f
        0x424c0000    # 51.0f
        0x41ab3333    # 21.4f
        0x422a0000    # 42.5f
        0x420a6666    # 34.6f
        0x422a0000    # 42.5f
    .end array-data

    :array_13f
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_140
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_141
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_142
    .array-data 4
        0x420c0000    # 35.0f
        0x41d00000    # 26.0f
        0x41d40000    # 26.5f
        0x419b3333    # 19.4f
        0x41d40000    # 26.5f
        0x42026666    # 32.6f
    .end array-data

    :array_143
    .array-data 4
        0x41a00000    # 20.0f
        0x42440000    # 49.0f
        0x41a00000    # 20.0f
        0x41d80000    # 27.0f
        0x41e80000    # 29.0f
        0x41d80000    # 27.0f
    .end array-data

    :array_144
    .array-data 4
        0x42100000    # 36.0f
        0x41d80000    # 27.0f
        0x41dc0000    # 27.5f
        0x41a33333    # 20.4f
        0x41dc0000    # 27.5f
        0x42066666    # 33.6f
    .end array-data

    :array_145
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_146
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_147
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41400000    # 12.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_148
    .array-data 4
        0x40a00000    # 5.0f
        0x41d00000    # 26.0f
        0x41580000    # 13.5f
        0x419b3333    # 19.4f
        0x41580000    # 13.5f
        0x42026666    # 32.6f
    .end array-data

    :array_149
    .array-data 4
        0x41a00000    # 20.0f
        0x42440000    # 49.0f
        0x41a00000    # 20.0f
        0x41d80000    # 27.0f
        0x41300000    # 11.0f
        0x41d80000    # 27.0f
    .end array-data

    :array_14a
    .array-data 4
        0x40800000    # 4.0f
        0x41d80000    # 27.0f
        0x41480000    # 12.5f
        0x41a33333    # 20.4f
        0x41480000    # 12.5f
        0x42066666    # 33.6f
    .end array-data

    :array_14b
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_14c
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_14d
    .array-data 4
        0x41000000    # 8.0f
        0x41c80000    # 25.0f
        0x41000000    # 8.0f
        0x42500000    # 52.0f
    .end array-data

    :array_14e
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_14f
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_150
    .array-data 4
        0x41a00000    # 20.0f
        0x41f00000    # 30.0f
        0x41400000    # 12.0f
        0x41f00000    # 30.0f
    .end array-data

    :array_151
    .array-data 4
        0x40a00000    # 5.0f
        0x41f00000    # 30.0f
        0x41580000    # 13.5f
        0x41bb3333    # 23.4f
        0x41580000    # 13.5f
        0x42126666    # 36.6f
    .end array-data

    :array_152
    .array-data 4
        0x41a00000    # 20.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
        0x41400000    # 12.0f
        0x42400000    # 48.0f
    .end array-data

    :array_153
    .array-data 4
        0x41400000    # 12.0f
        0x42580000    # 54.0f
        0x40e00000    # 7.0f
        0x42400000    # 48.0f
        0x41880000    # 17.0f
        0x42400000    # 48.0f
    .end array-data

    :array_154
    .array-data 4
        0x41500000    # 13.0f
        0x42480000    # 50.0f
        0x41500000    # 13.0f
        0x41700000    # 15.0f
    .end array-data

    :array_155
    .array-data 4
        0x41500000    # 13.0f
        0x40e00000    # 7.0f
        0x40cccccd    # 6.4f
        0x41780000    # 15.5f
        0x419ccccd    # 19.6f
        0x41780000    # 15.5f
    .end array-data

    :array_156
    .array-data 4
        0x41d80000    # 27.0f
        0x42480000    # 50.0f
        0x41d80000    # 27.0f
        0x41700000    # 15.0f
    .end array-data

    :array_157
    .array-data 4
        0x41d80000    # 27.0f
        0x40e00000    # 7.0f
        0x41a33333    # 20.4f
        0x41780000    # 15.5f
        0x42066666    # 33.6f
        0x41780000    # 15.5f
    .end array-data

    :array_158
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_159
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_15a
    .array-data 4
        0x41a00000    # 20.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42000000    # 32.0f
        0x41400000    # 12.0f
        0x42200000    # 40.0f
    .end array-data

    :array_15b
    .array-data 4
        0x41400000    # 12.0f
        0x42380000    # 46.0f
        0x40e00000    # 7.0f
        0x42200000    # 40.0f
        0x41880000    # 17.0f
        0x42200000    # 40.0f
    .end array-data

    :array_15c
    .array-data 4
        0x41a00000    # 20.0f
        0x41c00000    # 24.0f
        0x41f00000    # 30.0f
        0x41c00000    # 24.0f
        0x41f00000    # 30.0f
        0x42100000    # 36.0f
    .end array-data

    :array_15d
    .array-data 4
        0x41f00000    # 30.0f
        0x42280000    # 42.0f
        0x41c80000    # 25.0f
        0x420e0000    # 35.5f
        0x420c0000    # 35.0f
        0x420e0000    # 35.5f
    .end array-data

    :array_15e
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_15f
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_160
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41200000    # 10.0f
        0x41d00000    # 26.0f
        0x41200000    # 10.0f
        0x42180000    # 38.0f
    .end array-data

    :array_161
    .array-data 4
        0x41200000    # 10.0f
        0x42300000    # 44.0f
        0x40a00000    # 5.0f
        0x42160000    # 37.5f
        0x41700000    # 15.0f
        0x42160000    # 37.5f
    .end array-data

    :array_162
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_163
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_164
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41f00000    # 30.0f
        0x41d00000    # 26.0f
        0x41f00000    # 30.0f
        0x42180000    # 38.0f
    .end array-data

    :array_165
    .array-data 4
        0x41f00000    # 30.0f
        0x42300000    # 44.0f
        0x41c80000    # 25.0f
        0x42160000    # 37.5f
        0x420c0000    # 35.0f
        0x42160000    # 37.5f
    .end array-data

    :array_166
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_167
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_168
    .array-data 4
        0x41a00000    # 20.0f
        0x42100000    # 36.0f
        0x41e00000    # 28.0f
        0x42100000    # 36.0f
        0x41e00000    # 28.0f
        0x42300000    # 44.0f
    .end array-data

    :array_169
    .array-data 4
        0x41e00000    # 28.0f
        0x42480000    # 50.0f
        0x41b80000    # 23.0f
        0x42300000    # 44.0f
        0x42040000    # 33.0f
        0x42300000    # 44.0f
    .end array-data

    :array_16a
    .array-data 4
        0x41500000    # 13.0f
        0x42440000    # 49.0f
        0x41500000    # 13.0f
        0x41900000    # 18.0f
        0x41a00000    # 20.0f
        0x41100000    # 9.0f
        0x41d80000    # 27.0f
        0x41900000    # 18.0f
        0x41d80000    # 27.0f
        0x42280000    # 42.0f
    .end array-data

    :array_16b
    .array-data 4
        0x41d80000    # 27.0f
        0x42440000    # 49.0f
        0x41a33333    # 20.4f
        0x42220000    # 40.5f
        0x42066666    # 33.6f
        0x42220000    # 40.5f
    .end array-data

    :array_16c
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_16d
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_16e
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41400000    # 12.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_16f
    .array-data 4
        0x40a00000    # 5.0f
        0x41d00000    # 26.0f
        0x41580000    # 13.5f
        0x419b3333    # 19.4f
        0x41580000    # 13.5f
        0x42026666    # 32.6f
    .end array-data

    :array_170
    .array-data 4
        0x41a00000    # 20.0f
        0x41d00000    # 26.0f
        0x41e00000    # 28.0f
        0x41d00000    # 26.0f
    .end array-data

    :array_171
    .array-data 4
        0x420c0000    # 35.0f
        0x41d00000    # 26.0f
        0x41d40000    # 26.5f
        0x419b3333    # 19.4f
        0x41d40000    # 26.5f
        0x42026666    # 32.6f
    .end array-data

    :array_172
    .array-data 4
        0x41a00000    # 20.0f
        0x42500000    # 52.0f
        0x41a00000    # 20.0f
        0x41900000    # 18.0f
    .end array-data

    :array_173
    .array-data 4
        0x41300000    # 11.0f
        0x41900000    # 18.0f
        0x41e80000    # 29.0f
        0x41900000    # 18.0f
    .end array-data

    :array_174
    .array-data 4
        0x40800000    # 4.0f
        0x41900000    # 18.0f
        0x41480000    # 12.5f
        0x41366666    # 11.4f
        0x41480000    # 12.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_175
    .array-data 4
        0x42100000    # 36.0f
        0x41900000    # 18.0f
        0x41dc0000    # 27.5f
        0x41366666    # 11.4f
        0x41dc0000    # 27.5f
        0x41c4cccd    # 24.6f
    .end array-data

    :array_176
    .array-data 4
        0x41400000    # 12.0f
        0x42440000    # 49.0f
        0x41400000    # 12.0f
        0x41b00000    # 22.0f
        0x41a00000    # 20.0f
        0x41300000    # 11.0f
        0x41e00000    # 28.0f
        0x41b00000    # 22.0f
        0x41e00000    # 28.0f
        0x42300000    # 44.0f
    .end array-data

    :array_177
    .array-data 4
        0x41e00000    # 28.0f
        0x424c0000    # 51.0f
        0x41ab3333    # 21.4f
        0x422a0000    # 42.5f
        0x420a6666    # 34.6f
        0x422a0000    # 42.5f
    .end array-data

    :array_178
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_179
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_17a
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
        0x41e00000    # 28.0f
    .end array-data

    :array_17b
    .array-data 4
        0x420c0000    # 35.0f
        0x41e00000    # 28.0f
        0x41d40000    # 26.5f
        0x41ab3333    # 21.4f
        0x41d40000    # 26.5f
        0x420a6666    # 34.6f
    .end array-data

    :array_17c
    .array-data 4
        0x41a00000    # 20.0f
        0x42440000    # 49.0f
        0x41a00000    # 20.0f
        0x41d80000    # 27.0f
        0x41e80000    # 29.0f
        0x41d80000    # 27.0f
    .end array-data

    :array_17d
    .array-data 4
        0x42100000    # 36.0f
        0x41d80000    # 27.0f
        0x41dc0000    # 27.5f
        0x41a33333    # 20.4f
        0x41dc0000    # 27.5f
        0x42066666    # 33.6f
    .end array-data

    :array_17e
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_17f
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data

    :array_180
    .array-data 4
        0x41a00000    # 20.0f
        0x41e00000    # 28.0f
        0x41400000    # 12.0f
        0x41e00000    # 28.0f
    .end array-data

    :array_181
    .array-data 4
        0x40a00000    # 5.0f
        0x41e00000    # 28.0f
        0x41580000    # 13.5f
        0x41ab3333    # 21.4f
        0x41580000    # 13.5f
        0x420a6666    # 34.6f
    .end array-data

    :array_182
    .array-data 4
        0x41a00000    # 20.0f
        0x42440000    # 49.0f
        0x41a00000    # 20.0f
        0x41d80000    # 27.0f
        0x41300000    # 11.0f
        0x41d80000    # 27.0f
    .end array-data

    :array_183
    .array-data 4
        0x40800000    # 4.0f
        0x41d80000    # 27.0f
        0x41480000    # 12.5f
        0x41a33333    # 20.4f
        0x41480000    # 12.5f
        0x42066666    # 33.6f
    .end array-data

    :array_184
    .array-data 4
        0x41a00000    # 20.0f
        0x42480000    # 50.0f
        0x41a00000    # 20.0f
        0x41700000    # 15.0f
    .end array-data

    :array_185
    .array-data 4
        0x41a00000    # 20.0f
        0x40e00000    # 7.0f
        0x41566666    # 13.4f
        0x41780000    # 15.5f
        0x41d4cccd    # 26.6f
        0x41780000    # 15.5f
    .end array-data
.end method
