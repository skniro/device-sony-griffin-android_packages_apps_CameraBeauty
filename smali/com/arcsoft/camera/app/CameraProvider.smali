.class public interface abstract Lcom/arcsoft/camera/app/CameraProvider;
.super Ljava/lang/Object;
.source "CameraProvider.java"


# virtual methods
.method public abstract closeCamera(Z)V
.end method

.method public abstract getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
.end method

.method public abstract getCurrentCameraId()I
.end method

.method public abstract getFirstBackCameraId()I
.end method

.method public abstract getFirstFrontCameraId()I
.end method

.method public abstract getNumberOfCameras()I
.end method

.method public abstract isBackFacingCamera(I)Z
.end method

.method public abstract isFrontFacingCamera(I)Z
.end method

.method public abstract isUsingNewApi()Z
.end method

.method public abstract requestCamera(I)V
.end method

.method public abstract setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V
.end method

.method public abstract waitingForCamera()Z
.end method
