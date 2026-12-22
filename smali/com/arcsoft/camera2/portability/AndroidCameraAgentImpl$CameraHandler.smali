.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;
.super Lcom/arcsoft/camera2/portability/HistoryHandler;
.source "AndroidCameraAgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CameraHandler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;
    }
.end annotation


# instance fields
.field private mArcCameraDevice:Landroid/hardware/Camera;

.field private mArcCameraId:I

.field private mCancelAfPending:I

.field private mIsCameraUnlocked:Z

.field private mIsPreviewStarted:Z

.field private mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;Landroid/os/Looper;)V
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 264
    invoke-direct {p0, p2}, Lcom/arcsoft/camera2/portability/HistoryHandler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    .line 242
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mCancelAfPending:I

    .line 244
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsCameraUnlocked:Z

    .line 246
    iput-boolean p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    return-void
.end method

.method private applySettingsToParameters(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/hardware/Camera$Parameters;)V
    .locals 5

    .line 715
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "===========applySettingsToParameters======settings.mChangedFlag="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 716
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v0

    .line 718
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    .line 719
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v1

    .line 720
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v2

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    invoke-virtual {p2, v2, v1}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    .line 723
    :cond_0
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_1

    .line 724
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v1

    .line 725
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v2

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    invoke-virtual {p2, v2, v1}, Landroid/hardware/Camera$Parameters;->setPictureSize(II)V

    .line 728
    :cond_1
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_3

    .line 729
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getPreviewFrameRate()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    .line 730
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getPreviewFrameRate()I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setPreviewFrameRate(I)V

    goto :goto_0

    .line 732
    :cond_2
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getPreviewFpsRangeMin()I

    move-result v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getPreviewFpsRangeMax()I

    move-result v2

    invoke-virtual {p2, v1, v2}, Landroid/hardware/Camera$Parameters;->setPreviewFpsRange(II)V

    .line 736
    :cond_3
    :goto_0
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit8 v1, v1, 0x10

    if-eqz v1, :cond_4

    .line 737
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getPhotoJpegCompressionQuality()I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setJpegQuality(I)V

    .line 740
    :cond_4
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_5

    .line 741
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewFormat()I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setPreviewFormat(I)V

    .line 744
    :cond_5
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit8 v1, v1, 0x40

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 745
    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 746
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentZoomRatio()F

    move-result v1

    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->getZoomRatios()Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->zoomRatioToIndex(FLjava/util/List;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setZoom(I)V

    .line 748
    :cond_6
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v1, v1, 0x4000

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 749
    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_WHITE_BALANCE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 750
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->isAutoWhiteBalanceLocked()Z

    move-result v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setAutoWhiteBalanceLock(Z)V

    .line 752
    :cond_7
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_8

    .line 753
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getExposureCompensationIndex()I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setExposureCompensation(I)V

    .line 755
    :cond_8
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_9

    .line 756
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 758
    :cond_9
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 759
    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_EXPOSURE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 760
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->isAutoExposureLocked()Z

    move-result v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setAutoExposureLock(Z)V

    .line 762
    :cond_a
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v2, 0x40000000    # 2.0f

    and-int/2addr v1, v2

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 763
    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    sget-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v1, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 764
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getFocusAreas()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_b

    .line 765
    invoke-virtual {p2, v2}, Landroid/hardware/Camera$Parameters;->setFocusAreas(Ljava/util/List;)V

    goto :goto_1

    .line 767
    :cond_b
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getFocusAreas()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setFocusAreas(Ljava/util/List;)V

    .line 770
    :cond_c
    :goto_1
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v3, 0x20000000

    and-int/2addr v1, v3

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 771
    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    sget-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v1, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 772
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getMeteringAreas()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_d

    .line 773
    invoke-virtual {p2, v2}, Landroid/hardware/Camera$Parameters;->setMeteringAreas(Ljava/util/List;)V

    goto :goto_2

    .line 775
    :cond_d
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getMeteringAreas()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setMeteringAreas(Ljava/util/List;)V

    .line 778
    :cond_e
    :goto_2
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_f

    .line 779
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFlashMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->NO_FLASH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    if-eq v1, v2, :cond_f

    .line 780
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFlashMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    .line 782
    :cond_f
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_10

    .line 783
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->NO_SCENE_MODE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eq v1, v2, :cond_10

    .line 784
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 785
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setSceneMode(Ljava/lang/String;)V

    .line 789
    :cond_10
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_11

    .line 790
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getWhiteBalance()Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getWhiteBalance()Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 791
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getWhiteBalance()Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setWhiteBalance(Ljava/lang/String;)V

    .line 794
    :cond_11
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v2, 0x800000

    and-int/2addr v1, v2

    if-eqz v1, :cond_12

    .line 795
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentColorEffect()Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object v1

    if-eqz v1, :cond_12

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentColorEffect()Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 796
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentColorEffect()Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setColorEffect(Ljava/lang/String;)V

    .line 799
    :cond_12
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v2, 0x2000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_13

    .line 800
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getAntibanding()Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object v1

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getAntibanding()Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 801
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getAntibanding()Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xb

    .line 802
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/hardware/Camera$Parameters;->setAntibanding(Ljava/lang/String;)V

    .line 805
    :cond_13
    iget v1, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v2, 0x1000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_15

    .line 806
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentISO()Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object v1

    if-eqz v1, :cond_15

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentISO()Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 807
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentISO()Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "isoauto"

    .line 808
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v0, "auto"

    goto :goto_3

    .line 811
    :cond_14
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    :goto_3
    const-string v1, "iso"

    .line 813
    invoke-virtual {p2, v1, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 816
    :cond_15
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x4000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_16

    .line 817
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentVideoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    .line 818
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "video-size"

    invoke-virtual {p2, v1, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 820
    :cond_16
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 821
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 822
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->isVideoStabilizationEnabled()Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/hardware/Camera$Parameters;->setVideoStabilization(Z)V

    .line 825
    :cond_17
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x8000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 826
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZSL:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 827
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getZSLEnabled()Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "on"

    goto :goto_4

    :cond_18
    const-string v0, "off"

    :goto_4
    const-string/jumbo v1, "zsl"

    invoke-virtual {p2, v1, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 829
    :cond_19
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x10000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 830
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->DENOISE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 831
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getDenoiseEnabled()Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "denoise-on"

    goto :goto_5

    :cond_1a
    const-string v0, "denoise-off"

    :goto_5
    const-string v1, "denoise"

    invoke-virtual {p2, v1, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 833
    :cond_1b
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x40000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 834
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FLIP:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 835
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getFlip()Ljava/lang/String;

    move-result-object v0

    const-string v1, "snapshot-picture-flip"

    invoke-virtual {p2, v1, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 837
    :cond_1c
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x100000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    .line 838
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->HDR_BURST:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 839
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getHdrBurstEnabled()Z

    move-result v0

    const-string v1, "3"

    const-string v2, "num-snaps-per-shutter"

    const-string v3, "ae-bracket-hdr"

    const-string v4, "capture-burst-exposures"

    if-eqz v0, :cond_1d

    const-string v0, "0,-10,10"

    .line 840
    invoke-virtual {p2, v4, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AE-Bracket"

    .line 841
    invoke-virtual {p2, v3, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 842
    invoke-virtual {p2, v2, v1}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_1d
    const-string v0, ""

    .line 844
    invoke-virtual {p2, v4, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Off"

    .line 845
    invoke-virtual {p2, v3, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    invoke-virtual {p2, v2, v1}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 850
    :cond_1e
    :goto_6
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const v1, 0x8000

    and-int/2addr v0, v1

    if-eqz v0, :cond_1f

    .line 851
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->isRecordingHintEnabled()Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/hardware/Camera$Parameters;->setRecordingHint(Z)V

    .line 853
    :cond_1f
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    if-eqz v0, :cond_20

    .line 854
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getExifThumbnailSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 855
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    if-lez v1, :cond_20

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    if-lez v1, :cond_20

    .line 856
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    invoke-virtual {p2, v1, v0}, Landroid/hardware/Camera$Parameters;->setJpegThumbnailSize(II)V

    .line 859
    :cond_20
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_21

    .line 860
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoFormat()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/hardware/Camera$Parameters;->setPictureFormat(I)V

    .line 863
    :cond_21
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    if-eqz v0, :cond_23

    .line 864
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getGpsData()Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;

    move-result-object v0

    if-nez v0, :cond_22

    .line 866
    invoke-virtual {p2}, Landroid/hardware/Camera$Parameters;->removeGpsData()V

    goto :goto_7

    .line 868
    :cond_22
    iget-wide v1, v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->stampTime:J

    invoke-virtual {p2, v1, v2}, Landroid/hardware/Camera$Parameters;->setGpsTimestamp(J)V

    .line 869
    iget-object v1, v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->methodProcessing:Ljava/lang/String;

    if-eqz v1, :cond_23

    .line 870
    iget-wide v1, v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyAltitude:D

    invoke-virtual {p2, v1, v2}, Landroid/hardware/Camera$Parameters;->setGpsAltitude(D)V

    .line 871
    iget-wide v1, v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLatitude:D

    invoke-virtual {p2, v1, v2}, Landroid/hardware/Camera$Parameters;->setGpsLatitude(D)V

    .line 872
    iget-wide v1, v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLongitude:D

    invoke-virtual {p2, v1, v2}, Landroid/hardware/Camera$Parameters;->setGpsLongitude(D)V

    .line 873
    iget-object v0, v0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->methodProcessing:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/hardware/Camera$Parameters;->setGpsProcessingMethod(Ljava/lang/String;)V

    .line 877
    :cond_23
    :goto_7
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x200000

    and-int/2addr v0, v1

    if-eqz v0, :cond_24

    .line 878
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->setShotModeParams(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/hardware/Camera$Parameters;)V

    .line 881
    :cond_24
    iget v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mChangedFlag:I

    const/high16 v1, 0x400000

    and-int/2addr v0, v1

    if-eqz v0, :cond_25

    .line 882
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->setCustomerParams(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/hardware/Camera$Parameters;)V

    .line 884
    :cond_25
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string p1, "===========applySettingsToParameters============>"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method private capture(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;)V
    .locals 3

    .line 324
    :try_start_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera.takePicture(shutter, raw, postView, jpeg) shutter="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mShutterCB:Landroid/hardware/Camera$ShutterCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",raw="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mRawCB:Landroid/hardware/Camera$PictureCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",postView="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mPostViewCB:Landroid/hardware/Camera$PictureCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",jpeg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mJpegCB:Landroid/hardware/Camera$PictureCallback;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 325
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->printParameters(Landroid/hardware/Camera$Parameters;)V

    .line 328
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v0, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mShutterCB:Landroid/hardware/Camera$ShutterCallback;

    iget-object v1, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mRawCB:Landroid/hardware/Camera$PictureCallback;

    iget-object v2, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mPostViewCB:Landroid/hardware/Camera$PictureCallback;

    iget-object p1, p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;->mJpegCB:Landroid/hardware/Camera$PictureCallback;

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/hardware/Camera;->takePicture(Landroid/hardware/Camera$ShutterCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 331
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "take picture failed."

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 332
    throw p0
.end method

.method private enableShutterSound(Z)V
    .locals 3

    .line 306
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera.enableShutterSound(enable) enable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 307
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {p0, p1}, Landroid/hardware/Camera;->enableShutterSound(Z)Z

    return-void
.end method

.method private setAutoFocusMoveCallback(Landroid/hardware/Camera;Ljava/lang/Object;)V
    .locals 2

    .line 313
    :try_start_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Camera.setAutoFocusMoveCallback(cb) cb="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 314
    check-cast p2, Landroid/hardware/Camera$AutoFocusMoveCallback;

    invoke-virtual {p1, p2}, Landroid/hardware/Camera;->setAutoFocusMoveCallback(Landroid/hardware/Camera$AutoFocusMoveCallback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 316
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 317
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private setCustomerParams(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/hardware/Camera$Parameters;)V
    .locals 1

    .line 946
    iget-object p0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    if-lez p0, :cond_0

    .line 947
    iget-object p0, p1, Lcom/arcsoft/camera2/portability/CameraSettings;->mMapParams:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 948
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 949
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 950
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 951
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 952
    invoke-virtual {p2, v0, p1}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private setFaceDetectionListener(Landroid/hardware/Camera$FaceDetectionListener;)V
    .locals 3

    .line 280
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "setFaceDetectionListener"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 281
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera.setFaceDetectionListener(listener) listener="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 282
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {p0, p1}, Landroid/hardware/Camera;->setFaceDetectionListener(Landroid/hardware/Camera$FaceDetectionListener;)V

    return-void
.end method

.method private setPreviewTexture(Ljava/lang/Object;)V
    .locals 3

    .line 297
    :try_start_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera.setPreviewTexture(surfaceTexture) surfaceTexture="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 298
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    check-cast p1, Landroid/graphics/SurfaceTexture;

    invoke-virtual {p0, p1}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 300
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    const-string v0, "Could not set preview texture"

    invoke-static {p1, v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private setShotModeParams(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/hardware/Camera$Parameters;)V
    .locals 16

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 889
    iget v0, v0, Lcom/arcsoft/camera2/portability/CameraSettings;->mModeShot:I

    const-string v2, "0,0,0,0"

    const-string v3, "capture-burst-exposures"

    const-string v4, "3"

    const-string v5, "AE-Bracket"

    const-string v6, "on"

    const-string v7, "1"

    const-string v8, "off"

    const-string v9, "0"

    const-string v11, "snapshot-burst-num"

    const-string v13, "Off"

    const-string v14, "num-snaps-per-shutter"

    const-string v15, "ae-bracket-hdr"

    const-string/jumbo v12, "zsl"

    const-string v10, "cam-mode"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 916
    :pswitch_0
    invoke-virtual {v1, v10, v7}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 917
    invoke-virtual {v1, v12, v6}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 918
    invoke-virtual {v1, v15, v5}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 919
    invoke-virtual {v1, v14, v4}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 920
    invoke-virtual {v1, v3, v2}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 924
    :pswitch_1
    invoke-virtual {v1, v10, v7}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    invoke-virtual {v1, v12, v6}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    invoke-virtual {v1, v15, v13}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x6

    .line 927
    invoke-virtual {v1, v14, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    .line 928
    invoke-virtual {v1, v11, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    goto :goto_0

    .line 907
    :pswitch_2
    invoke-virtual {v1, v10, v9}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 908
    invoke-virtual {v1, v12, v8}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 909
    invoke-virtual {v1, v15, v5}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 910
    invoke-virtual {v1, v14, v4}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 911
    invoke-virtual {v1, v3, v2}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 899
    :pswitch_3
    invoke-virtual {v1, v10, v7}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 900
    invoke-virtual {v1, v12, v6}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 901
    invoke-virtual {v1, v15, v13}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 902
    invoke-virtual {v1, v14, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    .line 903
    invoke-virtual {v1, v11, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    goto :goto_0

    .line 932
    :pswitch_4
    invoke-virtual {v1, v10, v9}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 933
    invoke-virtual {v1, v12, v8}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 934
    invoke-virtual {v1, v15, v13}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x6

    .line 935
    invoke-virtual {v1, v14, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    .line 936
    invoke-virtual {v1, v11, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    goto :goto_0

    :pswitch_5
    const/4 v0, 0x1

    .line 891
    invoke-virtual {v1, v10, v9}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    invoke-virtual {v1, v12, v8}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 893
    invoke-virtual {v1, v15, v13}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 894
    invoke-virtual {v1, v14, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    .line 895
    invoke-virtual {v1, v11, v0}, Landroid/hardware/Camera$Parameters;->set(Ljava/lang/String;I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private startFaceDetection()V
    .locals 2

    .line 268
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "startFaceDetection"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 269
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Camera.startFaceDetection()"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 270
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {p0}, Landroid/hardware/Camera;->startFaceDetection()V

    return-void
.end method

.method private stopFaceDetection()V
    .locals 2

    .line 274
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "stopFaceDetection"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 275
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Camera.stopFaceDetection()"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 276
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {p0}, Landroid/hardware/Camera;->stopFaceDetection()V

    return-void
.end method

.method private updateCapabilities()V
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    .line 287
    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    .line 288
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraFocusModes(Landroid/hardware/Camera$Parameters;)V

    .line 289
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraFlashModes(Landroid/hardware/Camera$Parameters;)V

    .line 290
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildCameraWhiteBalances(Landroid/hardware/Camera$Parameters;)V

    .line 291
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;->buildAntibanding(Landroid/hardware/Camera$Parameters;)V

    :cond_0
    return-void
.end method

.method private zoomRatioToIndex(FLjava/util/List;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float/2addr p1, p0

    float-to-int p0, p1

    .line 965
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p2, p0}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    move-result p0

    if-ltz p0, :cond_0

    return p0

    :cond_0
    add-int/lit8 p0, p0, 0x1

    neg-int p0, p0

    .line 972
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-ne p0, p1, :cond_1

    add-int/lit8 p0, p0, -0x1

    :cond_1
    return p0
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 12

    .line 347
    invoke-super {p0, p1}, Lcom/arcsoft/camera2/portability/HistoryHandler;->handleMessage(Landroid/os/Message;)V

    .line 348
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage - action = \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/CameraActions;->stringify(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 350
    :try_start_0
    iget v3, p1, Landroid/os/Message;->what:I

    const/4 v4, 0x0

    if-eq v3, v2, :cond_14

    if-eq v3, v1, :cond_13

    const/4 v5, 0x3

    if-eq v3, v5, :cond_12

    const/4 v5, 0x4

    if-eq v3, v5, :cond_11

    const/4 v5, 0x5

    if-eq v3, v5, :cond_10

    const/16 v5, 0x6c

    if-eq v3, v5, :cond_f

    const/16 v5, 0x6d

    if-eq v3, v5, :cond_17

    const/16 v5, 0x1cd

    if-eq v3, v5, :cond_e

    const/16 v5, 0x1d3

    if-eq v3, v5, :cond_d

    const/16 v5, 0x1cf

    if-eq v3, v5, :cond_c

    const/16 v5, 0x1d0

    if-eq v3, v5, :cond_b

    const/16 v5, 0x259

    const/16 v6, 0x8

    if-eq v3, v5, :cond_a

    const/16 v5, 0x25a

    if-eq v3, v5, :cond_9

    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    packed-switch v3, :pswitch_data_2

    packed-switch v3, :pswitch_data_3

    .line 660
    new-instance v3, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid CameraProxy message="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p1, Landroid/os/Message;->what:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 551
    :pswitch_0
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->getBlocking()Landroid/hardware/Camera$Parameters;

    move-result-object v3

    .line 552
    iget v4, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v4}, Landroid/hardware/Camera$Parameters;->setRotation(I)V

    .line 553
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v4, v3}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 554
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 555
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->printParameters(Landroid/hardware/Camera$Parameters;)V

    .line 557
    :cond_0
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->invalidate()V

    goto/16 :goto_0

    .line 535
    :pswitch_1
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$300(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v3

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v3, v5}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getPreviewOrientation(I)I

    move-result v3

    .line 536
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Camera.setDisplayOrientation(degrees) degrees="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 537
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v5, v3}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 538
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v3

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v3

    if-eq v3, v6, :cond_17

    .line 539
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->getBlocking()Landroid/hardware/Camera$Parameters;

    move-result-object v3

    .line 540
    iget v5, p1, Landroid/os/Message;->arg2:I

    if-lez v5, :cond_1

    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v4}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$300(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v4

    iget v5, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v5}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getJpegOrientation(I)I

    move-result v4

    :cond_1
    invoke-virtual {v3, v4}, Landroid/hardware/Camera$Parameters;->setRotation(I)V

    .line 541
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v4, v3}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 542
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 543
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->printParameters(Landroid/hardware/Camera$Parameters;)V

    .line 545
    :cond_2
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->invalidate()V

    goto/16 :goto_0

    .line 624
    :pswitch_2
    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v3, v2, :cond_3

    move v4, v2

    :cond_3
    invoke-direct {p0, v4}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->enableShutterSound(Z)V

    goto/16 :goto_0

    .line 524
    :pswitch_3
    iget v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mCancelAfPending:I

    sub-int/2addr v3, v2

    iput v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mCancelAfPending:I

    goto/16 :goto_0

    .line 562
    :pswitch_4
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Camera.setZoomChangeListener(listener) listener="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 563
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/Camera$OnZoomChangeListener;

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->setZoomChangeListener(Landroid/hardware/Camera$OnZoomChangeListener;)V

    goto/16 :goto_0

    .line 529
    :pswitch_5
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-direct {p0, v3, v4}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->setAutoFocusMoveCallback(Landroid/hardware/Camera;Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 514
    :pswitch_6
    iget v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mCancelAfPending:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mCancelAfPending:I

    .line 515
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    const-string v4, "Camera.cancelAutoFocus()"

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 516
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->cancelAutoFocus()V

    .line 517
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    goto/16 :goto_0

    .line 501
    :pswitch_7
    iget v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mCancelAfPending:I

    if-lez v3, :cond_4

    .line 502
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleMessage - Ignored AUTO_FOCUS because there was "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mCancelAfPending:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " pending CANCEL_AUTO_FOCUS messages"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 505
    :cond_4
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v3

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    .line 506
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Camera.autoFocus(cb) cb="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 507
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/Camera$AutoFocusCallback;

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->autoFocus(Landroid/hardware/Camera$AutoFocusCallback;)V

    goto/16 :goto_0

    .line 589
    :pswitch_8
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->getBlocking()Landroid/hardware/Camera$Parameters;

    move-result-object v3

    .line 590
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 591
    invoke-direct {p0, v4, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->applySettingsToParameters(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/hardware/Camera$Parameters;)V

    .line 592
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v4, v3}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 593
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 594
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->printParameters(Landroid/hardware/Camera$Parameters;)V

    .line 596
    :cond_5
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->invalidate()V

    goto/16 :goto_0

    .line 629
    :pswitch_9
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->invalidate()V

    goto/16 :goto_0

    .line 612
    :pswitch_a
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, [Landroid/hardware/Camera$Parameters;

    .line 613
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->getBlocking()Landroid/hardware/Camera$Parameters;

    move-result-object v5

    .line 614
    aput-object v5, v3, v4

    goto/16 :goto_0

    .line 601
    :pswitch_b
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->getBlocking()Landroid/hardware/Camera$Parameters;

    move-result-object v3

    .line 602
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/hardware/Camera$Parameters;->unflatten(Ljava/lang/String;)V

    .line 603
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v4, v3}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 604
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 605
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->printParameters(Landroid/hardware/Camera$Parameters;)V

    .line 607
    :cond_6
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->invalidate()V

    goto/16 :goto_0

    .line 496
    :pswitch_c
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, [B

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->addCallbackBuffer([B)V

    goto/16 :goto_0

    .line 480
    :pswitch_d
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    if-nez v3, :cond_7

    goto/16 :goto_0

    .line 483
    :cond_7
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Camera.setPreviewCallbackWithBuffer(cb) cb="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 484
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/Camera$PreviewCallback;

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->setPreviewCallbackWithBuffer(Landroid/hardware/Camera$PreviewCallback;)V

    goto/16 :goto_0

    .line 471
    :pswitch_e
    iget-boolean v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    if-eqz v3, :cond_17

    .line 472
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    const-string v5, "Camera.stopPreview()"

    invoke-static {v3, v5}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 473
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->stopPreview()V

    .line 474
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    goto/16 :goto_0

    .line 455
    :pswitch_f
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;

    .line 457
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "START_PREVIEW_ASYNC cbForward="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", mbPreviewStarted="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 458
    iget-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    if-nez v4, :cond_8

    .line 459
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v4

    const-string v5, "Camera.startPreview()"

    invoke-static {v4, v5}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 460
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v4}, Landroid/hardware/Camera;->startPreview()V

    .line 461
    iput-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    :cond_8
    if-eqz v3, :cond_17

    .line 464
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->onPreviewStarted()V

    goto/16 :goto_0

    .line 438
    :pswitch_10
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-direct {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->setPreviewTexture(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 650
    :cond_9
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->updateCapabilities()V

    .line 652
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    if-eqz v3, :cond_17

    .line 654
    invoke-interface {v3}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;->onCapabilitiesChanged()V

    goto/16 :goto_0

    .line 634
    :cond_a
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v3

    invoke-virtual {v3, v6}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    .line 635
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;

    invoke-direct {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->capture(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;)V

    .line 637
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CAPTURE_PHOTO mCameraUnlocked="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsCameraUnlocked:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", mbPreviewStarted="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 639
    iget-boolean v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsCameraUnlocked:Z

    if-nez v3, :cond_17

    .line 640
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    goto/16 :goto_0

    .line 578
    :cond_b
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->stopFaceDetection()V

    goto/16 :goto_0

    .line 573
    :cond_c
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->startFaceDetection()V

    goto/16 :goto_0

    .line 583
    :cond_d
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Camera.setErrorCallback(cb) cb="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 584
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/Camera$ErrorCallback;

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->setErrorCallback(Landroid/hardware/Camera$ErrorCallback;)V

    goto/16 :goto_0

    .line 568
    :cond_e
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/hardware/Camera$FaceDetectionListener;

    invoke-direct {p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->setFaceDetectionListener(Landroid/hardware/Camera$FaceDetectionListener;)V

    goto/16 :goto_0

    .line 489
    :cond_f
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Camera.setOneShotPreviewCallback(cb) cb="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 490
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/Camera$PreviewCallback;

    invoke-virtual {v3, v4}, Landroid/hardware/Camera;->setOneShotPreviewCallback(Landroid/hardware/Camera$PreviewCallback;)V

    goto/16 :goto_0

    .line 429
    :cond_10
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    const-string v5, "Camera.lock()"

    invoke-static {v3, v5}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 430
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->lock()V

    .line 431
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    .line 432
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsCameraUnlocked:Z

    goto/16 :goto_0

    .line 421
    :cond_11
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    const-string v4, "Camera.unlock()"

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 422
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->unlock()V

    .line 423
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    .line 424
    iput-boolean v2, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsCameraUnlocked:Z

    goto/16 :goto_0

    .line 400
    :cond_12
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;

    .line 401
    iget v7, p1, Landroid/os/Message;->arg1:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    :try_start_1
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v5

    const-string v6, "Camera.reconnect()"

    invoke-static {v5, v6}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 404
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v5}, Landroid/hardware/Camera;->reconnect()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 412
    :try_start_2
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    .line 413
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v4}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    if-eqz v3, :cond_17

    .line 415
    new-instance v4, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    iget-object v8, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-static {v6}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$300(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v9

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v10

    const/4 v11, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v11}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;ILandroid/hardware/Camera;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$1;)V

    invoke-virtual {v3, v4}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    goto/16 :goto_0

    :catch_0
    move-exception v4

    .line 406
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    if-eqz v3, :cond_17

    .line 408
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    iget v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraId:I

    invoke-virtual {p0, v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->generateHistoryString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/arcsoft/camera2/portability/CameraAgent$OpenCameraForwardCallback;->onReconnectionFailure(Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 387
    :cond_13
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    .line 388
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsCameraUnlocked:Z

    .line 390
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    if-eqz v3, :cond_17

    .line 391
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v3

    const-string v4, "Camera.release()"

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 392
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v3}, Landroid/hardware/Camera;->release()V

    .line 393
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    .line 394
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    goto/16 :goto_0

    .line 352
    :cond_14
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    .line 353
    iget v7, p1, Landroid/os/Message;->arg1:I

    .line 354
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v5

    invoke-virtual {v5}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v5

    if-eq v5, v2, :cond_15

    .line 355
    invoke-virtual {p0, v7}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->generateHistoryString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v7, v4}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenedAlready(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 359
    :cond_15
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Opening camera "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " with camera1 API"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 360
    invoke-static {v7}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v5

    iput-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    if-eqz v5, :cond_16

    .line 363
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsCameraUnlocked:Z

    .line 364
    iput-boolean v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mIsPreviewStarted:Z

    .line 365
    iput v7, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraId:I

    .line 367
    new-instance v4, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-direct {v4, v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;-><init>(Landroid/hardware/Camera;)V

    iput-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    .line 369
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraDeviceInfo;->create()Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraDeviceInfo;

    move-result-object v5

    invoke-virtual {v5, v7}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraDeviceInfo;->getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$302(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    .line 371
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mParameterCache:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$ParametersCache;->getBlocking()Landroid/hardware/Camera$Parameters;

    move-result-object v4

    .line 372
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    new-instance v6, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    invoke-direct {v6, v4}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;-><init>(Landroid/hardware/Camera$Parameters;)V

    invoke-static {v5, v6}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$102(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    .line 374
    iget-object v4, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v4}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V

    if-eqz v3, :cond_17

    .line 376
    new-instance v4, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;

    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    iget-object v8, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-static {v6}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$300(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v9

    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$100(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;

    move-result-object v10

    const/4 v11, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v11}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraProxyImpl;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;ILandroid/hardware/Camera;Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$1;)V

    invoke-interface {v3, v4}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    goto :goto_0

    :cond_16
    if-eqz v3, :cond_17

    .line 380
    invoke-virtual {p0, v7}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->generateHistoryString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v7, v4}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenFailure(ILjava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 696
    :cond_17
    :goto_0
    :pswitch_11
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->unblockSyncWaiters(Landroid/os/Message;)V

    goto/16 :goto_4

    :catchall_0
    move-exception p0

    goto/16 :goto_5

    :catch_1
    move-exception v3

    .line 664
    :try_start_3
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception during camera operation "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p1, Landroid/os/Message;->what:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v3}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 665
    iget v4, p1, Landroid/os/Message;->what:I

    if-eq v4, v1, :cond_18

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_18

    .line 667
    :try_start_4
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v4, "Camera.release()"

    invoke-static {v1, v4}, Lcom/arcsoft/camera/debug/LogUtil;->intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 668
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    invoke-virtual {v1}, Landroid/hardware/Camera;->release()V

    .line 669
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$200(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraStateHolder;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->setCameraState(I)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 671
    :catch_2
    :try_start_5
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v1

    const-string v2, "Fail to release the camera."

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 673
    :goto_1
    iput-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    goto :goto_3

    .line 675
    :cond_18
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->mArcCameraDevice:Landroid/hardware/Camera;

    if-nez v0, :cond_1b

    .line 676
    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v2, :cond_19

    .line 677
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 678
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_1a

    .line 679
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->generateHistoryString(I)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, v2, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenFailure(ILjava/lang/String;)V

    goto :goto_2

    .line 682
    :cond_19
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot handle message "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCameraProxy is null."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 696
    :cond_1a
    :goto_2
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->unblockSyncWaiters(Landroid/os/Message;)V

    return-void

    .line 687
    :cond_1b
    :goto_3
    :try_start_6
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$500(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    move-result-object v0

    monitor-enter v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 688
    :try_start_7
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$600(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$1;

    invoke-direct {v2, p0, v3}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$1;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;Ljava/lang/RuntimeException;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 694
    monitor-exit v0

    goto/16 :goto_0

    :goto_4
    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 696
    :goto_5
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->unblockSyncWaiters(Landroid/os/Message;)V

    .line 697
    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_11
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc9
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x12d
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1f5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public printParameters(Landroid/hardware/Camera$Parameters;)V
    .locals 2

    .line 701
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string v0, "-------------------- Parameters --------------------"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 703
    invoke-virtual {p1}, Landroid/hardware/Camera$Parameters;->flatten()Ljava/lang/String;

    move-result-object p0

    .line 704
    new-instance p1, Ljava/util/StringTokenizer;

    const-string v0, ";"

    invoke-direct {p1, p0, v0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v0, 0xa

    .line 706
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 707
    :goto_0
    invoke-virtual {p1}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 708
    invoke-virtual {p1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 710
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public requestTakePicture(Landroid/hardware/Camera$ShutterCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;)V
    .locals 7

    .line 337
    new-instance v6, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler$CaptureCallbacks;-><init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;Landroid/hardware/Camera$ShutterCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;)V

    const/16 p1, 0x259

    .line 338
    invoke-virtual {p0, p1, v6}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$CameraHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
