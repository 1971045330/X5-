.class public final Lio/github/ybshayu/ns/data/AppRepo$Entry;
.super Ljava/lang/Object;
.source "AppRepo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/AppRepo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final desc:Ljava/lang/String;

.field public final iconPath:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->label:Ljava/lang/String;

    .line 44
    iput-object p2, p0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->pkg:Ljava/lang/String;

    .line 45
    iput-object p3, p0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->desc:Ljava/lang/String;

    .line 46
    iput-object p4, p0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->iconPath:Ljava/lang/String;

    .line 47
    return-void
.end method


# virtual methods
.method public known()Z
    .locals 1

    .line 51
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$Entry;->iconPath:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
