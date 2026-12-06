.class public final Lio/github/ybshayu/ns/data/Health$Item;
.super Ljava/lang/Object;
.source "Health.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/Health;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Item"
.end annotation


# instance fields
.field public bound:Z

.field public final core:Z

.field public final label:Ljava/lang/String;

.field public final service:Ljava/lang/String;

.field public up:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lio/github/ybshayu/ns/data/Health$Item;->label:Ljava/lang/String;

    .line 29
    iput-object p2, p0, Lio/github/ybshayu/ns/data/Health$Item;->service:Ljava/lang/String;

    .line 30
    iput-boolean p3, p0, Lio/github/ybshayu/ns/data/Health$Item;->core:Z

    .line 31
    return-void
.end method


# virtual methods
.method public ok()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/Health$Item;->up:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/Health$Item;->bound:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public stateText()Ljava/lang/String;
    .locals 1

    .line 40
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/Health$Item;->up:Z

    if-nez v0, :cond_0

    const-string v0, "\u670d\u52a1\u7f3a\u5931"

    return-object v0

    .line 41
    :cond_0
    iget-boolean v0, p0, Lio/github/ybshayu/ns/data/Health$Item;->bound:Z

    if-nez v0, :cond_1

    const-string v0, "\u672a\u8fde\u63a5"

    return-object v0

    .line 42
    :cond_1
    const-string v0, "\u6b63\u5e38"

    return-object v0
.end method
