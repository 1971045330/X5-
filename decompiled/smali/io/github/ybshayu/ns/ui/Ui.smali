.class public final Lio/github/ybshayu/ns/ui/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# static fields
.field public static final TAG_CARD:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 218
    const-string v0, "nisa.card"

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sput v0, Lio/github/ybshayu/ns/ui/Ui;->TAG_CARD:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    return-void
.end method

.method public static card()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 104
    invoke-static {}, Lio/github/ybshayu/ns/ui/Palette;->card()I

    move-result v0

    const/high16 v1, 0x41b00000    # 22.0f

    const v2, 0x21ffffff

    invoke-static {v1, v0, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    return-object v0
.end method

.method public static cardBox(Landroid/content/Context;FF)Landroid/widget/FrameLayout;
    .locals 1

    .line 140
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-static {}, Lio/github/ybshayu/ns/ui/Ui;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 142
    float-to-int p0, p1

    float-to-int p1, p2

    invoke-virtual {v0, p0, p1, p0, p1}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 143
    return-object v0
.end method

.method public static cardTagged(Landroid/view/View;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 257
    sget v0, Lio/github/ybshayu/ns/ui/Ui;->TAG_CARD:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 258
    invoke-static {}, Lio/github/ybshayu/ns/ui/Ui;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static chip()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 109
    const/high16 v0, 0x41500000    # 13.0f

    const v1, 0x17ffffff

    const v2, 0x1affffff

    invoke-static {v0, v1, v2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    return-object v0
.end method

.method public static col(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 129
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 131
    return-object v0
.end method

.method public static divider(Landroid/content/Context;III)Landroid/view/View;
    .locals 1

    .line 205
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 206
    invoke-virtual {v0, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 207
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 212
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static ellipsize(Landroid/widget/TextView;I)Landroid/widget/TextView;
    .locals 1

    .line 42
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 43
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 44
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 45
    return-object p0
.end method

.method public static flGravity(III)Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    .line 174
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 175
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 176
    return-object v0
.end method

.method public static flp(II)Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    .line 163
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public static flpm(IIIIIII)Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    .line 167
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 168
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 169
    invoke-virtual {v0, p3, p4, p5, p6}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 170
    return-object v0
.end method

.method public static frame(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 1

    .line 135
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static glass(FII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 94
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 95
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 96
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 97
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 98
    if-eqz p2, :cond_0

    const/4 p0, 0x1

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 99
    :cond_0
    return-object v0
.end method

.method public static icon(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;
    .locals 7

    .line 76
    new-instance v6, Lio/github/ybshayu/ns/ui/IconView;

    const/high16 v3, 0x41c00000    # 24.0f

    const/high16 v4, 0x41c00000    # 24.0f

    const v5, 0x3fd9999a    # 1.7f

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/IconView;-><init>(Landroid/content/Context;Ljava/lang/String;FFF)V

    .line 77
    invoke-virtual {v6, p3}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 78
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    float-to-int p1, p2

    invoke-direct {p0, p1, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, p0}, Lio/github/ybshayu/ns/ui/IconView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    return-object v6
.end method

.method public static iconFill(Landroid/content/Context;Ljava/lang/String;FI)Lio/github/ybshayu/ns/ui/IconView;
    .locals 7

    .line 83
    new-instance v6, Lio/github/ybshayu/ns/ui/IconView;

    const/high16 v3, 0x41c00000    # 24.0f

    const/high16 v4, 0x41c00000    # 24.0f

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lio/github/ybshayu/ns/ui/IconView;-><init>(Landroid/content/Context;Ljava/lang/String;FFF)V

    .line 84
    const/4 p0, 0x1

    invoke-virtual {v6, p0}, Lio/github/ybshayu/ns/ui/IconView;->setFillMode(Z)V

    .line 85
    invoke-virtual {v6, p3}, Lio/github/ybshayu/ns/ui/IconView;->setColor(I)V

    .line 86
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    float-to-int p1, p2

    invoke-direct {p0, p1, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, p0}, Lio/github/ybshayu/ns/ui/IconView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    return-object v6
.end method

.method public static lp(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 149
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public static lp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 153
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method public static lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 157
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 158
    invoke-virtual {v0, p3, p4, p5, p6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 159
    return-object v0
.end method

.method public static margin(Landroid/view/View;IIII)V
    .locals 1

    .line 180
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 181
    instance-of v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    .line 182
    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 184
    :cond_0
    return-void
.end method

.method public static oval(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 113
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 114
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 115
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 116
    if-eqz p1, :cond_0

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 117
    :cond_0
    return-object v0
.end method

.method public static retintCards(Landroid/view/View;II)V
    .locals 2

    .line 242
    if-nez p0, :cond_0

    return-void

    .line 243
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 244
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget v1, Lio/github/ybshayu/ns/ui/Ui;->TAG_CARD:I

    if-ne v0, v1, :cond_1

    .line 245
    const/high16 v0, 0x41b00000    # 22.0f

    invoke-static {v0, p1, p2}, Lio/github/ybshayu/ns/ui/Ui;->glass(FII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 247
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 248
    check-cast p0, Landroid/view/ViewGroup;

    .line 249
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 250
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lio/github/ybshayu/ns/ui/Ui;->retintCards(Landroid/view/View;II)V

    .line 249
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 253
    :cond_2
    return-void
.end method

.method public static retintText(Landroid/view/View;II)V
    .locals 2

    .line 227
    if-eqz p0, :cond_3

    if-ne p1, p2, :cond_0

    goto :goto_1

    .line 228
    :cond_0
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 229
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 230
    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    if-ne v1, p1, :cond_1

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 232
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 233
    check-cast p0, Landroid/view/ViewGroup;

    .line 234
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 235
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lio/github/ybshayu/ns/ui/Ui;->retintText(Landroid/view/View;II)V

    .line 234
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 238
    :cond_2
    return-void

    .line 227
    :cond_3
    :goto_1
    return-void
.end method

.method public static row(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 123
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 124
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 125
    return-object v0
.end method

.method public static setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .locals 2

    .line 53
    if-nez p0, :cond_0

    return-void

    .line 54
    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    .line 55
    :cond_1
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 56
    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    :cond_3
    return-void
.end method

.method public static shadowText(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 0

    .line 36
    invoke-static {p0, p1, p2, p3, p4}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    .line 37
    const/high16 p1, 0x40200000    # 2.5f

    const/4 p2, 0x0

    const p3, 0x3f99999a    # 1.2f

    const/high16 p4, -0x39000000    # -32768.0f

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 38
    return-object p0
.end method

.method public static size(Landroid/view/View;II)V
    .locals 1

    .line 187
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 188
    if-nez v0, :cond_0

    .line 189
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    goto :goto_0

    .line 191
    :cond_0
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 192
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 194
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    return-void
.end method

.method public static spaced(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 64
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 65
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 66
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 67
    if-lez v1, :cond_1

    const/16 v2, 0x2009

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 68
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 66
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 70
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 64
    :cond_3
    :goto_1
    return-object p0
.end method

.method public static spacer(Landroid/content/Context;)Landroid/view/View;
    .locals 4

    .line 199
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 200
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    return-object v0
.end method

.method public static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 25
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 26
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 27
    const/4 p0, 0x0

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 28
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 29
    if-eqz p4, :cond_0

    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 30
    :cond_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 31
    return-object v0
.end method
