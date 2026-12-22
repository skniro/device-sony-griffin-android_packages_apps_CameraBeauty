.class public interface abstract Lcom/arcsoft/camera2/portability/CameraDeviceInfo;
.super Ljava/lang/Object;
.source "CameraDeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
    }
.end annotation


# static fields
.field public static final NO_DEVICE:I = -0x1


# virtual methods
.method public abstract getBackCameraFirstId()I
.end method

.method public abstract getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
.end method

.method public abstract getCameraNum()I
.end method

.method public abstract getFrontCameraFirstId()I
.end method
