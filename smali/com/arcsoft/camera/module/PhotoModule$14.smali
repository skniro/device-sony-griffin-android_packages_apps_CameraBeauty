.class Lcom/arcsoft/camera/module/PhotoModule$14;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule;->updateParameterPreviewRatio()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;

.field final synthetic val$optimalSize:Lcom/arcsoft/camera2/portability/Size;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera2/portability/Size;)V
    .locals 0

    .line 2826
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$14;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$14;->val$optimalSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewStarted()V
    .locals 2

    .line 2829
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "updateCamera2PreviewRatioWithPictureSize : onPreviewStarted."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2830
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$14;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRatioChanged:Z

    .line 2831
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$14;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$14;->val$optimalSize:Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewSurfaceSize(Lcom/arcsoft/camera2/portability/Size;)V

    return-void
.end method
