.class Lio/github/ybshayu/ns/ui/page/AppsPage$15;
.super Ljava/lang/Object;
.source "AppsPage.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/AppsPage;->sortByOrder(Ljava/util/List;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/github/ybshayu/ns/data/AppRepo$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$ord:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 521
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$15;->val$ord:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/github/ybshayu/ns/data/AppRepo$Entry;Lio/github/ybshayu/ns/data/AppRepo$Entry;)I
    .locals 3

    .line 523
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$15;->val$ord:Ljava/util/List;

    iget-object p1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 524
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/AppsPage$15;->val$ord:Ljava/util/List;

    iget-object p2, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    .line 525
    const/4 v0, 0x0

    if-gez p1, :cond_0

    if-gez p2, :cond_0

    return v0

    .line 526
    :cond_0
    const/4 v1, 0x1

    if-gez p1, :cond_1

    return v1

    .line 527
    :cond_1
    const/4 v2, -0x1

    if-gez p2, :cond_2

    return v2

    .line 528
    :cond_2
    if-ge p1, p2, :cond_3

    const/4 v0, -0x1

    goto :goto_0

    :cond_3
    if-ne p1, p2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 521
    check-cast p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    check-cast p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-virtual {p0, p1, p2}, Lio/github/ybshayu/ns/ui/page/AppsPage$15;->compare(Lio/github/ybshayu/ns/data/AppRepo$Entry;Lio/github/ybshayu/ns/data/AppRepo$Entry;)I

    move-result p1

    return p1
.end method
