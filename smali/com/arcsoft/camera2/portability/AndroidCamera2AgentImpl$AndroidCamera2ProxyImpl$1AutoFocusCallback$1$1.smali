.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1$1;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1;->onAutoFocus(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1;

.field final synthetic val$cameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field final synthetic val$isFocused:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1;ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 1567
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1$1;->this$3:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1;

    iput-boolean p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1$1;->val$isFocused:Z

    iput-object p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1$1;->val$cameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1572
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1$1;->this$3:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1;->this$2:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback;->val$cameraAFCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    iget-boolean v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1$1;->val$isFocused:Z

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$1AutoFocusCallback$1$1;->val$cameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-interface {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;->onAutoFocus(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method
