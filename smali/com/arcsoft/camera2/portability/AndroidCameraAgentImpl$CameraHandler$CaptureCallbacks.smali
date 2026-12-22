.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CaptureCallbacks"
.end annotation


# instance fields
.field public final mJpegCB:Landroid/hardware/Camera$PictureCallback;

.field public final mPostViewCB:Landroid/hardware/Camera$PictureCallback;

.field public final mRawCB:Landroid/hardware/Camera$PictureCallback;

.field public final mShutterCB:Landroid/hardware/Camera$ShutterCallback;

.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;Landroid/hardware/Camera$ShutterCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->this$1:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 256
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mShutterCB:Landroid/hardware/Camera$ShutterCallback;

    .line 257
    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mRawCB:Landroid/hardware/Camera$PictureCallback;

    .line 258
    iput-object p4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mPostViewCB:Landroid/hardware/Camera$PictureCallback;

    .line 259
    iput-object p5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mJpegCB:Landroid/hardware/Camera$PictureCallback;

    return-void
.end method
