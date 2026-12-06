.class Lio/github/ybshayu/ns/ThemeState$1;
.super Ljava/lang/Object;
.source "ThemeState.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ThemeState;->setNight(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$night:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 54
    iput-boolean p1, p0, Lio/github/ybshayu/ns/ThemeState$1;->val$night:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 57
    iget-boolean v0, p0, Lio/github/ybshayu/ns/ThemeState$1;->val$night:Z

    invoke-static {v0}, Lio/github/ybshayu/ns/ThemeState;->access$000(Z)V

    .line 58
    return-void
.end method
