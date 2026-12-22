.class Lcom/arcsoft/camera/module/PhotoModule$2;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule;->onImageSaved(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Landroid/net/Uri;)V
    .locals 0

    .line 337
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$2;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$2;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 340
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$2;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$2;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/JUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "showCompareView: Org = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule$2;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {v3}, Lcom/arcsoft/camera/module/PhotoModule;->access$500(Lcom/arcsoft/camera/module/PhotoModule;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 342
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "showCompareView: Res = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 343
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$2;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v1, v1, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$2;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$500(Lcom/arcsoft/camera/module/PhotoModule;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->showCompareView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
