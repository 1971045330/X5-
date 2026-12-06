.class Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;
.super Ljava/lang/Object;
.source "MinimMusicCard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->fitLyric()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 287
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$100(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    .line 288
    invoke-static {v1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 289
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$100(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    .line 290
    invoke-static {v2}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    .line 291
    if-lez v0, :cond_3

    if-gtz v1, :cond_0

    goto :goto_2

    .line 292
    :cond_0
    iget-object v2, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v2}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$300(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)F

    move-result v2

    .line 294
    :goto_0
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 295
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, -0x80000000

    .line 296
    invoke-static {v0, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 298
    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 295
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->measure(II)V

    .line 300
    iget-object v3, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v3}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v3

    if-le v3, v1, :cond_2

    const/high16 v3, 0x41800000    # 16.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_1

    goto :goto_1

    .line 301
    :cond_1
    const/high16 v3, 0x40000000    # 2.0f

    sub-float/2addr v2, v3

    goto :goto_0

    .line 303
    :cond_2
    :goto_1
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard$3;->this$0:Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;->access$200(Lio/github/ybshayu/ns/ui/minim/MinimMusicCard;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->requestLayout()V

    .line 304
    return-void

    .line 291
    :cond_3
    :goto_2
    return-void
.end method
