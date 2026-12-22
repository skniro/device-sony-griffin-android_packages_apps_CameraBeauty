.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->onImageAvailable(Landroid/media/ImageReader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;

.field final synthetic val$image:Landroid/media/Image;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;Landroid/media/Image;)V
    .locals 0

    .line 2352
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;->val$image:Landroid/media/Image;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2355
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->access$4800(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;->access$4700(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    move-result-object v1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$PreviewCallbackForward$1;->val$image:Landroid/media/Image;

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;->onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V

    return-void
.end method
