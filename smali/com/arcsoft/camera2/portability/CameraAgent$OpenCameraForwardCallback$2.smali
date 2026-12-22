.class Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$2;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

.field final synthetic val$camera:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$2;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$2;->val$camera:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$2;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->access$200(Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback$2;->val$camera:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
