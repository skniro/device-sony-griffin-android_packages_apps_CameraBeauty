.class final Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PreviewDataCb"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 1147
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera/module/PhotoModule$1;)V
    .locals 0

    .line 1147
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    return-void
.end method


# virtual methods
.method public onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
    .locals 1

    .line 1150
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {v0, p1, p2, p3}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)Z

    .line 1151
    iget-object p3, p0, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p3, p3, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p3, p3, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p3}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object p3

    if-eqz p3, :cond_0

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 1152
    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object p0

    invoke-interface {p0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    .line 1153
    aget-object p0, p1, p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    .line 1154
    invoke-virtual {p2, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->addCallbackBuffer([B)V

    :cond_0
    return-void
.end method
