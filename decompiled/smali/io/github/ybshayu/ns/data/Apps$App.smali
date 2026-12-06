.class public final Lio/github/ybshayu/ns/data/Apps$App;
.super Ljava/lang/Object;
.source "Apps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/Apps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "App"
.end annotation


# instance fields
.field public final desc:Ljava/lang/String;

.field public final icon:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field public final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lio/github/ybshayu/ns/data/Apps$App;->name:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lio/github/ybshayu/ns/data/Apps$App;->desc:Ljava/lang/String;

    .line 24
    iput-object p3, p0, Lio/github/ybshayu/ns/data/Apps$App;->pkg:Ljava/lang/String;

    .line 25
    iput-object p4, p0, Lio/github/ybshayu/ns/data/Apps$App;->icon:Ljava/lang/String;

    .line 26
    return-void
.end method
