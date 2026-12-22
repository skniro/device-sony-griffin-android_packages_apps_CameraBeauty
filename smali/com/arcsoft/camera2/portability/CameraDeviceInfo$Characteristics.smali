.class public abstract Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
.super Ljava/lang/Object;
.source "CameraDeviceInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraDeviceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Characteristics"
.end annotation


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Characteristics"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static isOrientationValid(I)Z
    .locals 2

    .line 67
    rem-int/lit8 v0, p0, 0x5a

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 68
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Provided display orientation is not divisible by 90"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    :cond_0
    if-ltz p0, :cond_2

    const/16 v0, 0x10e

    if-le p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    .line 72
    :cond_2
    :goto_0
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Provided display orientation is outside expected range"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1
.end method


# virtual methods
.method public abstract canCloseShutterSound()Z
.end method

.method public getJpegOrientation(I)I
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getRelativeImageOrientation(IZ)I

    move-result p0

    return p0
.end method

.method public getPreviewOrientation(I)I
    .locals 1

    const/4 v0, 0x1

    .line 29
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getRelativeImageOrientation(IZ)I

    move-result p0

    return p0
.end method

.method public getPreviewTransform(ILandroid/graphics/RectF;)Landroid/graphics/Matrix;
    .locals 1

    .line 51
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getPreviewTransform(ILandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Matrix;

    move-result-object p0

    return-object p0
.end method

.method public getPreviewTransform(ILandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Matrix;
    .locals 0

    .line 55
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isOrientationValid(I)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p2, p3}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    new-instance p0, Landroid/graphics/Matrix;

    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    .line 60
    sget-object p1, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p0, p2, p3, p1}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    return-object p0

    .line 56
    :cond_1
    :goto_0
    new-instance p0, Landroid/graphics/Matrix;

    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    return-object p0
.end method

.method protected getRelativeImageOrientation(IZ)I
    .locals 2

    .line 32
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isOrientationValid(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 37
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isFrontCamera()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 38
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getSensorOrientation()I

    move-result p0

    add-int/2addr p0, p1

    rem-int/lit16 v1, p0, 0x168

    if-eqz p2, :cond_3

    rsub-int p0, v1, 0x168

    .line 40
    rem-int/lit16 v1, p0, 0x168

    goto :goto_0

    .line 42
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isBackCamera()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 43
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getSensorOrientation()I

    move-result p0

    sub-int/2addr p0, p1

    add-int/lit16 p0, p0, 0x168

    rem-int/lit16 v1, p0, 0x168

    goto :goto_0

    .line 45
    :cond_2
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Camera is facing unhandled direction"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return v1
.end method

.method public abstract getSensitivityRange()Landroid/util/Range;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getSensorOrientation()I
.end method

.method public abstract isBackCamera()Z
.end method

.method public abstract isFrontCamera()Z
.end method
