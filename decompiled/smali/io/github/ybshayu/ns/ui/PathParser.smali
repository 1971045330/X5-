.class public final Lio/github/ybshayu/ns/ui/PathParser;
.super Ljava/lang/Object;
.source "PathParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/ybshayu/ns/ui/PathParser$Cur;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method private static angle(FFFF)F
    .locals 4

    .line 197
    mul-float v0, p0, p2

    mul-float v1, p1, p3

    add-float/2addr v0, v1

    .line 198
    mul-float v1, p0, p0

    mul-float v2, p1, p1

    add-float/2addr v1, v2

    mul-float v2, p2, p2

    mul-float v3, p3, p3

    add-float/2addr v2, v3

    mul-float v1, v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 199
    div-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, -0x40800000    # -1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->acos(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 200
    mul-float p0, p0, p3

    mul-float p1, p1, p2

    sub-float/2addr p0, p1

    const/4 p1, 0x0

    cmpg-float p0, p0, p1

    if-gez p0, :cond_0

    neg-float v0, v0

    .line 201
    :cond_0
    return v0
.end method

.method private static arcTo(Landroid/graphics/Path;FFFFFZZFF)V
    .locals 21

    .line 142
    move/from16 v0, p3

    move/from16 v1, p4

    move/from16 v2, p7

    move/from16 v3, p8

    move/from16 v4, p9

    const/4 v5, 0x0

    cmpl-float v6, v0, v5

    if-eqz v6, :cond_9

    cmpl-float v6, v1, v5

    if-eqz v6, :cond_9

    cmpl-float v6, p1, v3

    if-nez v6, :cond_0

    cmpl-float v6, p2, v4

    if-nez v6, :cond_0

    goto/16 :goto_2

    .line 146
    :cond_0
    move/from16 v6, p5

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 147
    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 148
    sub-float v7, p1, v3

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v7, v9

    sub-float v10, p2, v4

    div-float/2addr v10, v9

    .line 149
    mul-float v11, v8, v7

    mul-float v12, v6, v10

    add-float/2addr v11, v12

    .line 150
    neg-float v12, v6

    mul-float v12, v12, v7

    mul-float v10, v10, v8

    add-float/2addr v12, v10

    .line 151
    cmpg-float v7, v0, v5

    if-gez v7, :cond_1

    neg-float v0, v0

    .line 152
    :cond_1
    cmpg-float v7, v1, v5

    if-gez v7, :cond_2

    neg-float v1, v1

    .line 153
    :cond_2
    mul-float v7, v11, v11

    mul-float v10, v0, v0

    div-float/2addr v7, v10

    mul-float v10, v12, v12

    mul-float v13, v1, v1

    div-float/2addr v10, v13

    add-float/2addr v7, v10

    .line 154
    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v13, v7, v10

    if-lez v13, :cond_3

    .line 155
    float-to-double v13, v7

    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    double-to-float v7, v13

    .line 156
    mul-float v0, v0, v7

    .line 157
    mul-float v1, v1, v7

    .line 159
    :cond_3
    move/from16 v7, p6

    if-eq v7, v2, :cond_4

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_4
    const/high16 v7, -0x40800000    # -1.0f

    .line 160
    :goto_0
    mul-float v13, v0, v0

    mul-float v14, v13, v1

    mul-float v14, v14, v1

    mul-float v13, v13, v12

    mul-float v13, v13, v12

    sub-float/2addr v14, v13

    mul-float v15, v1, v1

    mul-float v15, v15, v11

    mul-float v15, v15, v11

    sub-float/2addr v14, v15

    .line 161
    add-float/2addr v13, v15

    .line 162
    div-float/2addr v14, v13

    invoke-static {v5, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    double-to-float v13, v13

    mul-float v7, v7, v13

    .line 163
    mul-float v13, v0, v7

    mul-float v13, v13, v12

    div-float/2addr v13, v1

    .line 164
    neg-float v14, v1

    mul-float v14, v14, v7

    mul-float v14, v14, v11

    div-float/2addr v14, v0

    .line 165
    mul-float v7, v8, v13

    mul-float v15, v6, v14

    sub-float/2addr v7, v15

    add-float v3, p1, v3

    div-float/2addr v3, v9

    add-float/2addr v7, v3

    .line 166
    mul-float v3, v6, v13

    mul-float v15, v8, v14

    add-float/2addr v3, v15

    add-float v4, p2, v4

    div-float/2addr v4, v9

    add-float/2addr v3, v4

    .line 168
    sub-float v4, v11, v13

    div-float/2addr v4, v0

    sub-float v9, v12, v14

    div-float/2addr v9, v1

    invoke-static {v10, v5, v4, v9}, Lio/github/ybshayu/ns/ui/PathParser;->angle(FFFF)F

    move-result v10

    .line 169
    neg-float v11, v11

    sub-float/2addr v11, v13

    div-float/2addr v11, v0

    neg-float v12, v12

    sub-float/2addr v12, v14

    div-float/2addr v12, v1

    invoke-static {v4, v9, v11, v12}, Lio/github/ybshayu/ns/ui/PathParser;->angle(FFFF)F

    move-result v4

    .line 171
    const v9, 0x40c90fdb

    if-nez v2, :cond_5

    cmpl-float v11, v4, v5

    if-lez v11, :cond_5

    sub-float/2addr v4, v9

    .line 172
    :cond_5
    if-eqz v2, :cond_6

    cmpg-float v2, v4, v5

    if-gez v2, :cond_6

    add-float/2addr v4, v9

    .line 174
    :cond_6
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v5, 0x3fc90fdb

    div-float/2addr v2, v5

    float-to-double v11, v2

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-int v2, v11

    .line 175
    const/4 v5, 0x1

    if-ge v2, v5, :cond_7

    const/4 v2, 0x1

    .line 176
    :cond_7
    int-to-float v5, v2

    div-float/2addr v4, v5

    .line 177
    const v5, 0x3faaaaab

    const/high16 v9, 0x40800000    # 4.0f

    div-float v9, v4, v9

    float-to-double v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->tan(D)D

    move-result-wide v11

    double-to-float v9, v11

    mul-float v9, v9, v5

    .line 178
    nop

    .line 179
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_8

    .line 180
    add-float v11, v10, v4

    .line 181
    float-to-double v12, v10

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v10, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    .line 182
    float-to-double v13, v11

    move/from16 p1, v4

    move v15, v5

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v5, v13

    .line 183
    mul-float v13, v0, v4

    mul-float v14, v13, v8

    add-float/2addr v14, v7

    mul-float v16, v1, v5

    mul-float v17, v16, v6

    sub-float v14, v14, v17

    .line 184
    mul-float v13, v13, v6

    add-float/2addr v13, v3

    mul-float v16, v16, v8

    add-float v13, v13, v16

    .line 185
    move/from16 v16, v2

    neg-float v2, v0

    mul-float v17, v2, v12

    mul-float v18, v17, v8

    mul-float v19, v1, v10

    mul-float v20, v19, v6

    sub-float v18, v18, v20

    .line 186
    mul-float v17, v17, v6

    mul-float v19, v19, v8

    add-float v17, v17, v19

    .line 187
    mul-float v2, v2, v5

    mul-float v5, v2, v8

    mul-float v4, v4, v1

    mul-float v19, v4, v6

    sub-float v5, v5, v19

    .line 188
    mul-float v2, v2, v6

    mul-float v4, v4, v8

    add-float/2addr v2, v4

    .line 189
    mul-float v10, v10, v0

    mul-float v4, v10, v8

    add-float/2addr v4, v7

    mul-float v12, v12, v1

    mul-float v19, v12, v6

    sub-float v4, v4, v19

    mul-float v18, v18, v9

    add-float v4, v4, v18

    mul-float v10, v10, v6

    add-float/2addr v10, v3

    mul-float v12, v12, v8

    add-float/2addr v10, v12

    mul-float v17, v17, v9

    add-float v10, v10, v17

    mul-float v5, v5, v9

    sub-float v5, v14, v5

    mul-float v2, v2, v9

    sub-float v2, v13, v2

    move-object/from16 p2, p0

    move/from16 p3, v4

    move/from16 p4, v10

    move/from16 p5, v5

    move/from16 p6, v2

    move/from16 p7, v14

    move/from16 p8, v13

    invoke-virtual/range {p2 .. p8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 192
    nop

    .line 179
    add-int/lit8 v5, v15, 0x1

    move/from16 v4, p1

    move v10, v11

    move/from16 v2, v16

    goto/16 :goto_1

    .line 194
    :cond_8
    return-void

    .line 143
    :cond_9
    :goto_2
    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 144
    return-void
.end method

.method public static parse(Ljava/lang/String;)Landroid/graphics/Path;
    .locals 19

    .line 16
    move-object/from16 v0, p0

    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 17
    new-instance v12, Lio/github/ybshayu/ns/ui/PathParser$Cur;

    invoke-direct {v12, v0}, Lio/github/ybshayu/ns/ui/PathParser$Cur;-><init>(Ljava/lang/String;)V

    .line 18
    nop

    .line 19
    const/4 v13, 0x0

    const/4 v1, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 20
    :goto_0
    iget v4, v12, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_13

    .line 21
    iget v4, v12, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 24
    const/16 v5, 0x20

    const/4 v6, 0x1

    if-eq v4, v5, :cond_12

    const/16 v5, 0x2c

    if-eq v4, v5, :cond_12

    const/16 v5, 0xa

    if-eq v4, v5, :cond_12

    const/16 v5, 0xd

    if-eq v4, v5, :cond_12

    const/16 v5, 0x9

    if-ne v4, v5, :cond_0

    goto/16 :goto_c

    .line 28
    :cond_0
    invoke-static {v4}, Ljava/lang/Character;->isLetter(C)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 29
    nop

    .line 30
    iget v1, v12, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    add-int/2addr v1, v6

    iput v1, v12, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    .line 31
    const/16 v1, 0x5a

    if-eq v4, v1, :cond_2

    const/16 v1, 0x7a

    if-ne v4, v1, :cond_1

    goto :goto_1

    :cond_1
    move/from16 v16, v4

    goto :goto_2

    .line 32
    :cond_2
    :goto_1
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 33
    nop

    .line 34
    nop

    .line 35
    move v1, v4

    move v2, v14

    move v3, v15

    goto :goto_0

    .line 28
    :cond_3
    move/from16 v16, v1

    .line 38
    :goto_2
    invoke-static/range {v16 .. v16}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v1

    .line 39
    invoke-static/range {v16 .. v16}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    .line 40
    const/16 v5, 0x4d

    const/16 v7, 0x4c

    if-ne v4, v5, :cond_6

    .line 41
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v4

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v5

    .line 42
    if-eqz v1, :cond_4

    .line 43
    add-float/2addr v2, v4

    .line 44
    add-float/2addr v3, v5

    goto :goto_3

    .line 46
    :cond_4
    nop

    .line 47
    move v2, v4

    move v3, v5

    .line 49
    :goto_3
    nop

    .line 50
    nop

    .line 51
    invoke-virtual {v11, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 52
    if-eqz v1, :cond_5

    const/16 v7, 0x6c

    .line 53
    :cond_5
    move v14, v2

    move v15, v3

    move v1, v7

    goto/16 :goto_b

    :cond_6
    if-ne v4, v7, :cond_8

    .line 54
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v4

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v5

    .line 55
    if-eqz v1, :cond_7

    .line 56
    add-float/2addr v2, v4

    .line 57
    add-float/2addr v3, v5

    goto :goto_4

    .line 59
    :cond_7
    nop

    .line 60
    move v2, v4

    move v3, v5

    .line 62
    :goto_4
    invoke-virtual {v11, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 63
    move/from16 v1, v16

    goto/16 :goto_b

    :cond_8
    const/16 v5, 0x48

    if-ne v4, v5, :cond_a

    .line 64
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v4

    .line 65
    if-eqz v1, :cond_9

    add-float/2addr v2, v4

    goto :goto_5

    :cond_9
    move v2, v4

    .line 66
    :goto_5
    invoke-virtual {v11, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 67
    move/from16 v1, v16

    goto/16 :goto_b

    :cond_a
    const/16 v5, 0x56

    if-ne v4, v5, :cond_c

    .line 68
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v4

    .line 69
    if-eqz v1, :cond_b

    add-float/2addr v3, v4

    goto :goto_6

    :cond_b
    move v3, v4

    .line 70
    :goto_6
    invoke-virtual {v11, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 71
    move/from16 v1, v16

    goto/16 :goto_b

    :cond_c
    const/16 v5, 0x43

    if-ne v4, v5, :cond_e

    .line 72
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v4

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v5

    .line 73
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v6

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v7

    .line 74
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v8

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v9

    .line 75
    if-eqz v1, :cond_d

    .line 76
    add-float/2addr v4, v2

    add-float/2addr v5, v3

    add-float/2addr v6, v2

    add-float/2addr v7, v3

    add-float/2addr v8, v2

    add-float/2addr v9, v3

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    goto :goto_7

    .line 75
    :cond_d
    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v7

    .line 78
    :goto_7
    move-object v1, v11

    move v6, v8

    move v7, v9

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 79
    nop

    .line 80
    nop

    .line 81
    move v2, v8

    move v3, v9

    move/from16 v1, v16

    goto :goto_b

    :cond_e
    const/16 v5, 0x41

    if-ne v4, v5, :cond_13

    .line 82
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v4

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v5

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v7

    .line 83
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v8

    float-to-int v8, v8

    .line 84
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v9

    float-to-int v9, v9

    .line 85
    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v10

    invoke-virtual {v12}, Lio/github/ybshayu/ns/ui/PathParser$Cur;->num()F

    move-result v17

    .line 86
    if-eqz v1, :cond_f

    .line 87
    add-float/2addr v10, v2

    .line 88
    add-float v17, v17, v3

    move/from16 v18, v17

    move/from16 v17, v10

    goto :goto_8

    .line 86
    :cond_f
    move/from16 v18, v17

    move/from16 v17, v10

    .line 90
    :goto_8
    if-eqz v8, :cond_10

    const/4 v8, 0x1

    goto :goto_9

    :cond_10
    const/4 v8, 0x0

    :goto_9
    if-eqz v9, :cond_11

    const/4 v9, 0x1

    goto :goto_a

    :cond_11
    const/4 v9, 0x0

    :goto_a
    move-object v1, v11

    move v6, v7

    move v7, v8

    move v8, v9

    move/from16 v9, v17

    move/from16 v10, v18

    invoke-static/range {v1 .. v10}, Lio/github/ybshayu/ns/ui/PathParser;->arcTo(Landroid/graphics/Path;FFFFFZZFF)V

    .line 91
    nop

    .line 92
    move/from16 v1, v16

    move/from16 v2, v17

    move/from16 v3, v18

    .line 96
    :goto_b
    goto/16 :goto_0

    .line 25
    :cond_12
    :goto_c
    iget v4, v12, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    add-int/2addr v4, v6

    iput v4, v12, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    .line 26
    goto/16 :goto_0

    .line 97
    :cond_13
    return-object v11
.end method
