.class Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;
.super Ljava/lang/Object;
.source "NetDiagOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->line(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

.field final synthetic val$kind:I

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 291
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    iput-object p2, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->val$text:Ljava/lang/String;

    iput p3, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->val$kind:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 293
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$500(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$000(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 294
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->val$text:Ljava/lang/String;

    const/high16 v2, 0x41500000    # 13.0f

    .line 295
    iget v3, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->val$kind:I

    const/4 v4, 0x1

    if-nez v3, :cond_1

    const v3, -0xcb3885

    goto :goto_0

    :cond_1
    if-ne v3, v4, :cond_2

    const v3, -0xa2a3

    goto :goto_0

    :cond_2
    const v3, -0xd0a07

    :goto_0
    const/4 v5, 0x0

    .line 294
    invoke-static {v0, v1, v2, v3, v5}, Lio/github/ybshayu/ns/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 296
    const/4 v1, 0x0

    const v2, 0x3fb33333    # 1.4f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 297
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 298
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 299
    iget v2, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->val$kind:I

    if-nez v2, :cond_3

    const v2, 0x1a34c77b

    goto :goto_1

    :cond_3
    if-ne v2, v4, :cond_4

    const v2, 0x1aff5d5d

    goto :goto_1

    :cond_4
    const v2, 0xfffffff

    :goto_1
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 300
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 301
    const/16 v1, 0xe

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 302
    iget-object v1, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v1}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$000(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, -0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x6

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lio/github/ybshayu/ns/ui/Ui;->lpm(IIFIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 304
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;->this$0:Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;->access$800(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay;)Landroid/widget/ScrollView;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5$1;-><init>(Lio/github/ybshayu/ns/ui/page/NetDiagOverlay$5;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 309
    return-void

    .line 293
    :cond_5
    :goto_2
    return-void
.end method
