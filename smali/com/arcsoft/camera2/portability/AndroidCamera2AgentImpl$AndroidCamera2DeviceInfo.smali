.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraDeviceInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AndroidCamera2DeviceInfo"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo$AndroidCharacteristics2;
    }
.end annotation


# instance fields
.field private final mArcCameraIds:[Ljava/lang/String;

.field private final mArcCameraManager:Landroid/hardware/camera2/CameraManager;

.field private final mArcFirstBackCameraId:I

.field private final mArcFirstFrontCameraId:I

.field private final mArcNumberOfCameras:I


# direct methods
.method public constructor <init>(Landroid/hardware/camera2/CameraManager;[Ljava/lang/String;I)V
    .locals 7

    .line 2153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2154
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 2155
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcCameraIds:[Ljava/lang/String;

    .line 2156
    iput p3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcNumberOfCameras:I

    const/4 p3, -0x1

    const/4 v0, 0x0

    move v1, p3

    move v2, v1

    .line 2160
    :goto_0
    array-length v3, p2

    if-ge v0, v3, :cond_2

    .line 2162
    :try_start_0
    aget-object v3, p2, v0

    invoke-virtual {p1, v3}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v3

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v1, p3, :cond_0

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    move v1, v0

    :cond_0
    if-ne v2, p3, :cond_1

    if-nez v3, :cond_1

    move v2, v0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 2174
    invoke-virtual {v3}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v3

    .line 2172
    invoke-virtual {v3}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_1

    :catch_2
    move-exception v3

    .line 2170
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Couldn\'t get characteristics of camera \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2177
    :cond_2
    iput v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcFirstBackCameraId:I

    .line 2178
    iput v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcFirstFrontCameraId:I

    return-void
.end method


# virtual methods
.method public getBackCameraFirstId()I
    .locals 0

    .line 2207
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcFirstBackCameraId:I

    return p0
.end method

.method public getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
    .locals 1

    .line 2184
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcCameraIds:[Ljava/lang/String;

    aget-object p1, v0, p1

    const/4 v0, 0x0

    .line 2186
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 2187
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo$AndroidCharacteristics2;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo$AndroidCharacteristics2;-><init>(Landroid/hardware/camera2/CameraCharacteristics;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    .line 2195
    invoke-virtual {p0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    return-object v0

    :catch_1
    move-exception p0

    .line 2192
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    return-object v0

    :catch_2
    move-exception p0

    .line 2189
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    return-object v0
.end method

.method public getCameraNum()I
    .locals 0

    .line 2202
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcNumberOfCameras:I

    return p0
.end method

.method public getFrontCameraFirstId()I
    .locals 0

    .line 2212
    iget p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2DeviceInfo;->mArcFirstFrontCameraId:I

    return p0
.end method
