.class Lio/github/ybshayu/ns/ui/home/StatusBar$4;
.super Ljava/lang/Object;
.source "StatusBar.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/home/StatusBar;->addPressFeedback(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/home/StatusBar;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/home/StatusBar$4;->this$0:Lio/github/ybshayu/ns/ui/home/StatusBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 239
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    .line 240
    if-nez p2, :cond_0

    .line 241
    const p2, 0x3ee66666    # 0.45f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 242
    :cond_0
    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    .line 243
    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 245
    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
