.class Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;
.super Ljava/lang/Object;
.source "WallpaperPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

.field final synthetic val$fAdded:I

.field final synthetic val$fFailed:I


# direct methods
.method constructor <init>(Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 979
    iput-object p1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    iput p2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fAdded:I

    iput p3, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fFailed:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 981
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-virtual {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->rebuild()V

    .line 982
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 983
    :cond_0
    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fAdded:I

    const-string v1, "\u5df2\u5bfc\u5165 "

    if-lez v0, :cond_1

    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fFailed:I

    if-lez v0, :cond_1

    .line 984
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fAdded:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5f20\uff0c"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fFailed:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5f20\u5931\u8d25"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 985
    :cond_1
    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fAdded:I

    if-lez v0, :cond_2

    .line 986
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fAdded:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5f20\uff08\u5b58\u8f66\u673a\uff0c\u62d4 U \u76d8\u4e0d\u5f71\u54cd\uff09"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 987
    :cond_2
    iget v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fFailed:I

    if-lez v0, :cond_3

    .line 988
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->val$fFailed:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u5f20\u65e0\u6cd5\u5199\u5165\u8f66\u673a\u5b58\u50a8"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 990
    :cond_3
    iget-object v0, p0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22$1;->this$1:Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;

    iget-object v0, v0, Lio/github/ybshayu/ns/ui/page/WallpaperPage$22;->this$0:Lio/github/ybshayu/ns/ui/page/WallpaperPage;

    invoke-static {v0}, Lio/github/ybshayu/ns/ui/page/WallpaperPage;->access$400(Lio/github/ybshayu/ns/ui/page/WallpaperPage;)Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;

    move-result-object v0

    const-string v1, "\u8fd9\u4e9b\u56fe\u7247\u5df2\u5728\u5217\u8868\u4e2d"

    invoke-interface {v0, v1}, Lio/github/ybshayu/ns/ui/page/WallpaperPage$Listener;->toast(Ljava/lang/String;)V

    .line 992
    :goto_0
    return-void
.end method
