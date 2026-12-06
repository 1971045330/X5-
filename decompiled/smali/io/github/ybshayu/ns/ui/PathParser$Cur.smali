.class final Lio/github/ybshayu/ns/ui/PathParser$Cur;
.super Ljava/lang/Object;
.source "PathParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/PathParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Cur"
.end annotation


# instance fields
.field final d:Ljava/lang/String;

.field pos:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    .line 106
    return-void
.end method


# virtual methods
.method num()F
    .locals 5

    .line 109
    :goto_0
    iget v0, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_1

    .line 110
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    iget v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 111
    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    const/16 v1, 0xd

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    .line 112
    :cond_0
    iget v0, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    add-int/2addr v0, v2

    iput v0, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    .line 116
    goto :goto_0

    .line 117
    :cond_1
    iget v0, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    .line 118
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_3

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    iget v3, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x2d

    if-eq v1, v3, :cond_2

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    iget v3, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x2b

    if-ne v1, v3, :cond_3

    .line 119
    :cond_2
    iget v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    add-int/2addr v1, v2

    iput v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    .line 121
    :cond_3
    const/4 v1, 0x0

    .line 122
    :goto_1
    iget v3, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    iget-object v4, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    .line 123
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    iget v4, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 124
    const/16 v4, 0x30

    if-lt v3, v4, :cond_4

    const/16 v4, 0x39

    if-gt v3, v4, :cond_4

    .line 125
    iget v3, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    add-int/2addr v3, v2

    iput v3, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    goto :goto_2

    .line 126
    :cond_4
    const/16 v4, 0x2e

    if-ne v3, v4, :cond_5

    if-nez v1, :cond_5

    .line 129
    nop

    .line 130
    iget v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    add-int/2addr v1, v2

    iput v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    const/4 v1, 0x1

    .line 134
    :goto_2
    goto :goto_1

    .line 135
    :cond_5
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->d:Ljava/lang/String;

    iget v2, p0, Lio/github/ybshayu/ns/ui/PathParser$Cur;->pos:I

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    return v0
.end method
