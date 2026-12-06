.class Lio/github/ybshayu/ns/data/AppRepo$4;
.super Ljava/lang/Object;
.source "AppRepo.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AppRepo;->sort(Ljava/util/List;)V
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


# direct methods
.method constructor <init>()V
    .locals 0

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/github/ybshayu/ns/data/AppRepo$Entry;Lio/github/ybshayu/ns/data/AppRepo$Entry;)I
    .locals 2

    .line 197
    iget-object v0, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/Apps;->orderOf(Ljava/lang/String;)I

    move-result v0

    .line 198
    iget-object v1, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    invoke-static {v1}, Lio/github/ybshayu/ns/data/Apps;->orderOf(Ljava/lang/String;)I

    move-result v1

    .line 199
    if-ltz v0, :cond_0

    if-ltz v1, :cond_0

    sub-int/2addr v0, v1

    return v0

    .line 200
    :cond_0
    if-ltz v0, :cond_1

    const/4 p1, -0x1

    return p1

    .line 201
    :cond_1
    if-ltz v1, :cond_2

    const/4 p1, 0x1

    return p1

    .line 202
    :cond_2
    iget-object p1, p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    iget-object p2, p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 195
    check-cast p1, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    check-cast p2, Lio/github/ybshayu/ns/data/AppRepo$Entry;

    invoke-virtual {p0, p1, p2}, Lio/github/ybshayu/ns/data/AppRepo$4;->compare(Lio/github/ybshayu/ns/data/AppRepo$Entry;Lio/github/ybshayu/ns/data/AppRepo$Entry;)I

    move-result p1

    return p1
.end method
