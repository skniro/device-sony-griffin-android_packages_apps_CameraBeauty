.class Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback$1;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->onPreviewStarted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->access$000(Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;->onPreviewStarted()V

    return-void
.end method
