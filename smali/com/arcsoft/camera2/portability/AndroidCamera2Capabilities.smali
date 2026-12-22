.class public Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;
.super Lcom/arcsoft/camera2/portability/CameraCapabilities;
.source "AndroidCamera2Capabilities.java"


# static fields
.field private static LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag; = null

.field private static final MAX_DURATION:J = 0x1fca055L


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 93
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "AndCam2Capabs"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method constructor <init>(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 1

    .line 98
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    invoke-direct {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;-><init>()V

    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;-><init>(Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;)V

    .line 100
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildNormalParams(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 101
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildSceneModes(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 102
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildFlashModes(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 103
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildFocusModes(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 104
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildWhiteBalances(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 105
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildColorEffects(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 106
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildISOs(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 107
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildAntibandings(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 109
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildSupportValue(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 111
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildSupportFeatureNative(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 112
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->printCapability()V

    return-void
.end method

.method public static antibandingFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;
    .locals 3

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 536
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert from API 2 antibanding: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 533
    :cond_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-object p0

    .line 531
    :cond_1
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING60HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-object p0

    .line 529
    :cond_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING50HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-object p0

    .line 527
    :cond_3
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGOFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-object p0
.end method

.method private buildColorEffects(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 4

    .line 240
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AVAILABLE_EFFECTS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    if-nez p1, :cond_0

    return-void

    .line 243
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget v2, p1, v1

    .line 244
    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->colorEffectFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 247
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mEffectColorSupported:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private buildISOs(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 3

    .line 267
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_SENSITIVITY_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Range;

    if-nez p1, :cond_0

    return-void

    .line 271
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mISOSupported:Ljava/util/List;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 272
    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 273
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v1, 0x64

    if-le v1, v0, :cond_1

    move v0, v1

    :cond_1
    :goto_0
    if-gt v0, p1, :cond_3

    .line 276
    invoke-static {v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->isoFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 279
    :cond_2
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mISOSupported:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v0, v0, 0x64

    goto :goto_0

    :cond_3
    return-void
.end method

.method private buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 630
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "is NULL"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 633
    check-cast p1, Ljava/util/EnumSet;

    invoke-virtual {p1}, Ljava/util/EnumSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Enum;

    if-nez p0, :cond_1

    .line 635
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ": ["

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 637
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 638
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    if-eqz p0, :cond_3

    .line 641
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_3
    const-string p0, "null"

    :goto_2
    return-object p0
.end method

.method private buildSupportFeatureNative(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 2

    .line 330
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mMaxZoomRatio:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 334
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_SNAPSHOT:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 336
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 337
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAreasFocusOfNumMax:I

    .line 338
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAreasFocusOfNumMax:I

    if-lez v0, :cond_1

    .line 339
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 343
    :cond_1
    iget v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mMaxNumOfMeteringArea:I

    if-lez v0, :cond_2

    .line 344
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 346
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_EXPOSURE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 347
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_WHITE_BALANCE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 349
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->isSupportVideoStabilization(Landroid/hardware/camera2/CameraCharacteristics;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 350
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 353
    :cond_3
    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraMinExposureCompensation:I

    if-nez p1, :cond_4

    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraMaxExposureCompensation:I

    if-eqz p1, :cond_5

    :cond_4
    iget p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraExposureCompensationStep:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_5

    .line 355
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->EXPOSURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_5
    return-void
.end method

.method private buildSupportValue(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 7

    .line 285
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 286
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraMinExposureCompensation:I

    .line 287
    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraMaxExposureCompensation:I

    .line 288
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_STEP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Rational;

    .line 289
    invoke-virtual {v0}, Landroid/util/Rational;->getNumerator()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/util/Rational;->getDenominator()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    iput v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraExposureCompensationStep:F

    .line 290
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->STATISTICS_INFO_MAX_FACE_COUNT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mMaxNumOfDetectedFacesSupported:I

    .line 291
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mMaxNumOfMeteringArea:I

    .line 292
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_AVAILABLE_MAX_DIGITAL_ZOOM:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mMaxZoomRatio:F

    .line 294
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_EXPOSURE_TIME_RANGE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    if-eqz v0, :cond_0

    .line 296
    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mTimeExposureMin:J

    .line 297
    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mTimeExposureMax:J

    .line 298
    sget-object v1, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "buildSupportValue exposureTimeRange = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/util/Range;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 304
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 305
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_MINIMUM_FOCUS_DISTANCE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 306
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_MINIMUM_FOCUS_DISTANCE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 309
    :cond_1
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_FOCUS_DISTANCE_CALIBRATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 310
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_FOCUS_DISTANCE_CALIBRATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_0

    :cond_2
    move v2, v3

    .line 313
    :goto_0
    sget-object v4, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "buildSupportValue focalLengths = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 314
    sget-object v1, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "buildSupportValue minFocusDistance = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 315
    sget-object v1, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "buildSupportValue FocusDistanceCalibration = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 317
    iput v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mDistanceFocusMin:F

    .line 320
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AWB:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 321
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AWB:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 323
    :cond_3
    sget-object p1, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "buildSupportValue maxWhiteBalance = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    int-to-float p1, v3

    .line 324
    iput p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mBalanceWhiteMax:F

    return-void
.end method

.method public static colorEffectFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 513
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert from API 2 color effect: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 510
    :pswitch_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->AQUA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 508
    :pswitch_1
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->BLACKBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 506
    :pswitch_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->WHITEBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 504
    :pswitch_3
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->POSTERIZE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 502
    :pswitch_4
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->SEPIA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 500
    :pswitch_5
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->SOLARIZE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 498
    :pswitch_6
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NEGATIVE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 496
    :pswitch_7
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->MONO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    .line 494
    :pswitch_8
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NONE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static focusModeFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
    .locals 3

    if-eqz p0, :cond_5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    .line 396
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert from API 2 focus mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 387
    :cond_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->EDOF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0

    .line 391
    :cond_1
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0

    .line 389
    :cond_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_VIDEO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0

    .line 383
    :cond_3
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->MACRO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0

    .line 393
    :cond_4
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0

    .line 385
    :cond_5
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->INFINITY:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0
.end method

.method private isSupportVideoStabilization(Landroid/hardware/camera2/CameraCharacteristics;)Z
    .locals 4

    .line 362
    sget-object p0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AVAILABLE_VIDEO_STABILIZATION_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 364
    array-length v0, p0

    move v1, p1

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p0, v1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    return v3

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return p1
.end method

.method public static isoFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;
    .locals 3

    sparse-switch p0, :sswitch_data_0

    .line 587
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert from API 2 iso: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 584
    :sswitch_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO6400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 582
    :sswitch_1
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO4800:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 580
    :sswitch_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO3200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 578
    :sswitch_3
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO2800:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 576
    :sswitch_4
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO2400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 574
    :sswitch_5
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO2000:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 572
    :sswitch_6
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO1600:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 570
    :sswitch_7
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO1400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 568
    :sswitch_8
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO1200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 566
    :sswitch_9
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO1000:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 564
    :sswitch_a
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO800:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 562
    :sswitch_b
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO700:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 560
    :sswitch_c
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO600:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 558
    :sswitch_d
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO500:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 556
    :sswitch_e
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO400:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 554
    :sswitch_f
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO300:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 552
    :sswitch_10
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO200:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    .line 550
    :sswitch_11
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISO100:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x64 -> :sswitch_11
        0xc8 -> :sswitch_10
        0x12c -> :sswitch_f
        0x190 -> :sswitch_e
        0x1f4 -> :sswitch_d
        0x258 -> :sswitch_c
        0x2bc -> :sswitch_b
        0x320 -> :sswitch_a
        0x3e8 -> :sswitch_9
        0x4b0 -> :sswitch_8
        0x578 -> :sswitch_7
        0x640 -> :sswitch_6
        0x7d0 -> :sswitch_5
        0x960 -> :sswitch_4
        0xaf0 -> :sswitch_3
        0xc80 -> :sswitch_2
        0x12c0 -> :sswitch_1
        0x1900 -> :sswitch_0
    .end sparse-switch
.end method

.method private printCapability()V
    .locals 3

    .line 614
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "print Capability START!"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 615
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesSceneSupported:Ljava/util/Set;

    const-string v2, "SceneModes"

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 616
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    const-string v2, "FocusModes"

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 617
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    const-string v2, "WhiteBalances"

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 618
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesFlashSupported:Ljava/util/Set;

    const-string v2, "FlashModes"

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 619
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mEffectColorSupported:Ljava/util/Set;

    const-string v2, "ColorEffect"

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 621
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAntibandingSupported:Ljava/util/Set;

    const-string v2, "Antibanding"

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 622
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mFeaturesSupported:Ljava/util/Set;

    const-string v2, "Features"

    invoke-direct {p0, v1, v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->buildPrintString(Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 625
    sget-object p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "print Capability END!"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public static sceneModeFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 445
    :pswitch_0
    sget v0, Lcom/arcsoft/camera2/portability/LegacyVendorTags;->CONTROL_SCENE_MODE_HDR:I

    if-ne p0, v0, :cond_0

    .line 446
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->HDR:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 434
    :pswitch_1
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->BARCODE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 430
    :pswitch_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->CANDLELIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 422
    :pswitch_3
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->PARTY:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 416
    :pswitch_4
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->SPORTS:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 428
    :pswitch_5
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->FIREWORKS:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 414
    :pswitch_6
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->STEADYPHOTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 412
    :pswitch_7
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->SUNSET:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 418
    :pswitch_8
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->SNOW:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 432
    :pswitch_9
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->BEACH:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 410
    :pswitch_a
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->THEATRE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 424
    :pswitch_b
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->NIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 426
    :pswitch_c
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->LANDSCAPE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 420
    :pswitch_d
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->PORTRAIT:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 436
    :pswitch_e
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->ACTION:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 440
    :pswitch_f
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->FACE_PRIORITY:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 438
    :pswitch_10
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    return-object p0

    .line 449
    :cond_0
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert from API 2 scene mode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public static whiteBalanceFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;
    .locals 3

    packed-switch p0, :pswitch_data_0

    .line 480
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unable to convert from API 2 white balance: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 467
    :pswitch_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->SHADE:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    .line 465
    :pswitch_1
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->TWILIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    .line 475
    :pswitch_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    .line 473
    :pswitch_3
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    .line 463
    :pswitch_4
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->WARM_FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    .line 471
    :pswitch_5
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    .line 469
    :pswitch_6
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->INCANDESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    .line 477
    :pswitch_7
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public buildAntibandings(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 4

    .line 253
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAntibandingSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 254
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_ANTIBANDING_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    if-nez p1, :cond_0

    return-void

    .line 257
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget v2, p1, v1

    .line 258
    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->antibandingFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 261
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAntibandingSupported:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected buildFlashModes(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 4

    .line 189
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesFlashSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 190
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 191
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 192
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 193
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->ON:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 194
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->TORCH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 195
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p1, v1

    const/4 v3, 0x4

    if-ne v2, v3, :cond_0

    .line 197
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesFlashSupported:Ljava/util/Set;

    sget-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->RED_EYE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected buildFocusModes(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 4

    .line 205
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 206
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AF_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    if-eqz p1, :cond_1

    .line 208
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p1, v1

    .line 209
    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->focusModeFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 211
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraSupportedFocusModes:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected buildNormalParams(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 8

    .line 117
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 119
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mSizesPreviewSupported:Ljava/util/List;

    const-class v2, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/Size;->buildListFromAndroidSizes(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 120
    invoke-virtual {v0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputFormats()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_0

    aget v5, v1, v4

    .line 121
    iget-object v6, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraSupportedPreviewFormats:Ljava/util/Set;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 122
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraSupportedPhotoFormats:Ljava/util/Set;

    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mCameraSupportedPreviewFormats:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 124
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mSizesPhotoSupported:Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->getSupportedCaptureSizes(Landroid/hardware/camera2/CameraCharacteristics;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/arcsoft/camera2/portability/Size;->buildListFromAndroidSizes(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 126
    iget-object v1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mSizesVideoSupported:Ljava/util/List;

    const-class v2, Landroid/media/MediaRecorder;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/Size;->buildListFromAndroidSizes(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 127
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mSizesThumbnailJpegSupported:Ljava/util/List;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->JPEG_AVAILABLE_THUMBNAIL_SIZES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 128
    invoke-virtual {p1, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    .line 127
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/arcsoft/camera2/portability/Size;->buildListFromAndroidSizes(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 130
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/util/Range;

    array-length v1, v0

    move v2, v3

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 131
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mRangeFpsPreviewSupported:Ljava/util/List;

    const/4 v6, 0x2

    new-array v6, v6, [I

    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    aput v7, v6, v3

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v7, 0x1

    aput v4, v6, v7

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 134
    :cond_1
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->STATISTICS_INFO_AVAILABLE_FACE_DETECT_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    array-length v0, p1

    :goto_2
    if-ge v3, v0, :cond_2

    aget v1, p1, v3

    .line 135
    iget-object v2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesDetectFaceSupported:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method protected buildSceneModes(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 4

    .line 173
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AVAILABLE_SCENE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    if-nez p1, :cond_0

    return-void

    .line 176
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget v2, p1, v1

    .line 177
    invoke-static {v2}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->sceneModeFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 180
    :cond_1
    iget-object v3, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesSceneSupported:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 182
    :cond_2
    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 183
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mModesSceneSupported:Ljava/util/Set;

    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method protected buildWhiteBalances(Landroid/hardware/camera2/CameraCharacteristics;)V
    .locals 6

    .line 219
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 220
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AWB_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-nez v0, :cond_0

    return-void

    .line 223
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget v4, v0, v3

    .line 224
    invoke-static {v4}, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->whiteBalanceFromInt(I)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 227
    :cond_1
    iget-object v5, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 229
    :cond_2
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    .line 230
    array-length v0, p1

    :goto_2
    if-ge v2, v0, :cond_4

    aget v1, p1, v2

    const/4 v3, 0x2

    if-ne v1, v3, :cond_3

    .line 232
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mBalancesWhiteSupported:Ljava/util/Set;

    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    :goto_3
    return-void
.end method

.method public getSupportedCaptureSizes(Landroid/hardware/camera2/CameraCharacteristics;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CameraCharacteristics;",
            ")",
            "Ljava/util/List<",
            "Landroid/util/Size;",
            ">;"
        }
    .end annotation

    .line 141
    sget-object p0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 142
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 153
    sget-object v0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "get yuv image info"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 v0, 0x23

    .line 154
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 157
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 158
    invoke-virtual {p0, v0, v4}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputMinFrameDuration(ILandroid/util/Size;)J

    move-result-wide v5

    const-wide/32 v7, 0x1fca055

    cmp-long v5, v5, v7

    if-ltz v5, :cond_0

    goto :goto_1

    .line 163
    :cond_0
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public isSupportedAntibanding()Z
    .locals 3

    .line 602
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAntibandingSupported:Ljava/util/Set;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAntibandingSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 604
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAntibandingSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mAntibandingSupported:Ljava/util/Set;

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method public isSupportedColorEffect()Z
    .locals 3

    .line 593
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mEffectColorSupported:Ljava/util/Set;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mEffectColorSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 595
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mEffectColorSupported:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mEffectColorSupported:Ljava/util/Set;

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NONE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method public isSupportedSensitivity()Z
    .locals 1

    .line 610
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mISOSupported:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2Capabilities;->mISOSupported:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
