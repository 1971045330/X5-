.class Lio/github/ybshayu/ns/data/AppRepo$5;
.super Ljava/lang/Object;
.source "AppRepo.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/data/AppRepo;->requestIcon(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/ybshayu/ns/data/AppRepo;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/data/AppRepo;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 223
    iput-object p1, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    iput-object p2, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 225
    nop

    .line 227
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-static {v2}, Lio/github/ybshayu/ns/data/AppRepo;->access$300(Lio/github/ybshayu/ns/data/AppRepo;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 228
    iget-object v3, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->val$pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 229
    if-eqz v3, :cond_0

    .line 230
    invoke-virtual {v2, v3, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v3

    .line 231
    if-eqz v3, :cond_0

    invoke-virtual {v3, v2}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 233
    :cond_0
    if-nez v1, :cond_1

    iget-object v3, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->val$pkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    :cond_1
    goto :goto_0

    .line 234
    :catchall_0
    move-exception v2

    .line 236
    :goto_0
    if-eqz v1, :cond_2

    const/4 v0, 0x1

    .line 237
    :cond_2
    if-eqz v0, :cond_3

    invoke-static {}, Lio/github/ybshayu/ns/data/AppRepo;->access$400()Landroid/util/LruCache;

    move-result-object v2

    iget-object v3, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->val$pkg:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    :cond_3
    iget-object v1, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-static {v1}, Lio/github/ybshayu/ns/data/AppRepo;->access$500(Lio/github/ybshayu/ns/data/AppRepo;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->val$pkg:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 243
    if-eqz v0, :cond_4

    .line 244
    iget-object v0, p0, Lio/github/ybshayu/ns/data/AppRepo$5;->this$0:Lio/github/ybshayu/ns/data/AppRepo;

    invoke-static {v0}, Lio/github/ybshayu/ns/data/AppRepo;->access$200(Lio/github/ybshayu/ns/data/AppRepo;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/github/ybshayu/ns/data/AppRepo$5$1;

    invoke-direct {v1, p0}, Lio/github/ybshayu/ns/data/AppRepo$5$1;-><init>(Lio/github/ybshayu/ns/data/AppRepo$5;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 250
    :cond_4
    return-void
.end method
