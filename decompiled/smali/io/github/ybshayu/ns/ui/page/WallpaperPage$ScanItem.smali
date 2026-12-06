.class final Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;
.super Ljava/lang/Object;
.source "WallpaperPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ScanItem"
.end annotation


# instance fields
.field final file:Ljava/io/File;

.field final h:I

.field final usb:Z

.field final w:I


# direct methods
.method constructor <init>(Ljava/io/File;IIZ)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->file:Ljava/io/File;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->w:I

    iput p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->h:I

    iput-boolean p4, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$ScanItem;->usb:Z

    .line 97
    return-void
.end method
