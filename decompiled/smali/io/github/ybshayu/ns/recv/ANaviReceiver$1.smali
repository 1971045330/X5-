.class Lio/github/ybshayu/ns/recv/ANaviReceiver$1;
.super Ljava/lang/Object;
.source "ANaviReceiver.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/recv/ANaviReceiver;->parseLanes(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/github/ybshayu/ns/data/DataHub$Lane;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/recv/ANaviReceiver;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/recv/ANaviReceiver;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lio/github/ybshayu/ns/recv/ANaviReceiver$1;->this$0:Lio/github/ybshayu/ns/recv/ANaviReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/github/ybshayu/ns/data/DataHub$Lane;Lio/github/ybshayu/ns/data/DataHub$Lane;)I
    .locals 0

    .line 313
    iget p1, p1, Lio/github/ybshayu/ns/data/DataHub$Lane;->number:I

    iget p2, p2, Lio/github/ybshayu/ns/data/DataHub$Lane;->number:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 311
    check-cast p1, Lio/github/ybshayu/ns/data/DataHub$Lane;

    check-cast p2, Lio/github/ybshayu/ns/data/DataHub$Lane;

    invoke-virtual {p0, p1, p2}, Lio/github/ybshayu/ns/recv/ANaviReceiver$1;->compare(Lio/github/ybshayu/ns/data/DataHub$Lane;Lio/github/ybshayu/ns/data/DataHub$Lane;)I

    move-result p1

    return p1
.end method
