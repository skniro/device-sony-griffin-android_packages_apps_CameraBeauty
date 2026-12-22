.class Lcom/arcsoft/camera/app/AppControllerImpl$8;
.super Ljava/lang/Object;
.source "AppControllerImpl.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/AppControllerImpl;->setupOneShotPreviewListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/AppControllerImpl;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V
    .locals 0

    .line 1048
    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$8;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
    .locals 0

    .line 1051
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl$8;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$400(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/module/CameraModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/CameraModule;->onPreviewInitialDataReceived()V

    return-void
.end method
