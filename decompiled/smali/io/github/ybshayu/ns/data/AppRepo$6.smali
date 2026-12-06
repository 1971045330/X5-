.class Lio/github/ybshayu/ns/data/AppRepo$6;
.super Ljava/lang/Object;
.source "AppRepo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AppRepo;->uninstallSilently(Landroid/content/Context;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$buf:[B

.field final synthetic val$is:Ljava/io/InputStream;


# direct methods
.method constructor <init>(Ljava/io/InputStream;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$6;->val$is:Ljava/io/InputStream;

    iput-object p2, p0, Lio/github/ybshayu/ns/data/AppRepo$6;->val$buf:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 276
    :goto_0
    :try_start_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$6;->val$is:Ljava/io/InputStream;

    iget-object v1, p0, Lio/github/ybshayu/ns/data/AppRepo$6;->val$buf:[B

    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz v0, :cond_0

    goto :goto_0

    .line 278
    :cond_0
    goto :goto_1

    .line 277
    :catchall_0
    move-exception v0

    .line 279
    :goto_1
    return-void
.end method
