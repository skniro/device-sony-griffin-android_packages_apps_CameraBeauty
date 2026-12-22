.class public interface abstract Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;
.super Ljava/lang/Object;
.source "CameraAgent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ArcCameraPictureCallback"
.end annotation


# virtual methods
.method public abstract onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
.end method

.method public abstract onPictureTaken([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
.end method
