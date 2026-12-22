.class Lcom/arcsoft/camera/module/PhotoModule$16;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;

.field final synthetic val$fileList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Ljava/util/List;)V
    .locals 0

    .line 3735
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$16;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$16;->val$fileList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 3738
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$16;->val$fileList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 3739
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$16;->val$fileList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/arcsoft/camera/utils/FileUtil;->getByteArrayFromFile(Ljava/lang/String;)[B

    move-result-object v1

    .line 3740
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule$16;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v2, v2, Lcom/arcsoft/camera/module/PhotoModule;->mFileDataList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 3742
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$16;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$16$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/PhotoModule$16$1;-><init>(Lcom/arcsoft/camera/module/PhotoModule$16;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
