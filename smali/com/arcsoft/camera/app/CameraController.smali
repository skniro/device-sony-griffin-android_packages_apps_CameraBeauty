.class public Lcom/arcsoft/camera/app/CameraController;
.super Ljava/lang/Object;
.source "CameraController.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;
.implements Lcom/arcsoft/camera/app/CameraProvider;


# static fields
.field private static final EMPTY_CAMERA_REQUEST:I = -0x1

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

.field private final mArcCameraAgentNg:Lcom/arcsoft/camera2/portability/CameraAgent;

.field private mArcCameraApi:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

.field private mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

.field private mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private final mCallbackHandler:Landroid/os/Handler;

.field private mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

.field private final mContext:Landroid/content/Context;

.field private mIsUsingNewApi:Z

.field private mRequestingCameraId:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CameraController"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent;Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)V
    .locals 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    .line 22
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgentNg:Lcom/arcsoft/camera2/portability/CameraAgent;

    const/4 v0, -0x1

    .line 28
    iput v0, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    const/4 v1, 0x0

    .line 36
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraController;->mIsUsingNewApi:Z

    .line 38
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    .line 51
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mContext:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    .line 53
    iput-object p3, p0, Lcom/arcsoft/camera/app/CameraController;->mCallbackHandler:Landroid/os/Handler;

    .line 54
    iput-object p4, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    .line 55
    iput-object p5, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraApi:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    .line 56
    sget-object p1, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_2:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    if-ne p5, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraController;->mIsUsingNewApi:Z

    .line 57
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent;->getCameraDeviceInfo()Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    if-nez p1, :cond_1

    .line 58
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    if-eqz p0, :cond_1

    const-string p1, "GETTING_CAMERA_INFO"

    .line 59
    invoke-interface {p0, v0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenFailure(ILjava/lang/String;)V

    :cond_1
    return-void
.end method

.method private static checkAndOpenCamera(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgent;ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
    .locals 2

    .line 244
    sget-object v0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "checkAndOpenCamera"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 246
    :try_start_0
    invoke-static {p0}, Lcom/arcsoft/camera/utils/CameraUtils;->throwIfCameraDisabled(Landroid/content/Context;)V

    .line 247
    invoke-virtual {p1, p3, p2, p4}, Lcom/arcsoft/camera2/portability/CameraAgent;->openCamera(Landroid/os/Handler;ILcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
    :try_end_0
    .catch Lcom/arcsoft/camera/CameraDisabledException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 249
    :catch_0
    new-instance p0, Lcom/arcsoft/camera/app/CameraController$1;

    invoke-direct {p0, p4, p2}, Lcom/arcsoft/camera/app/CameraController$1;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;I)V

    invoke-virtual {p3, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public closeCamera(Z)V
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    .line 232
    sget-object p0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "No camera open, not closing"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 235
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Closing camera"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 236
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    if-eqz v0, :cond_1

    .line 237
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0, v1, p1}, Lcom/arcsoft/camera2/portability/CameraAgent;->closeCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V

    :cond_1
    const/4 p1, 0x0

    .line 239
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 p1, -0x1

    .line 240
    iput p1, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    return-void
.end method

.method public getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 76
    :cond_0
    invoke-interface {p0, p1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentCameraId()I
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraId()I

    move-result p0

    return p0

    .line 84
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "getCurrentCameraId without an open camera... returning requested id"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 85
    iget p0, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    return p0
.end method

.method public getFirstBackCameraId()I
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 102
    :cond_0
    invoke-interface {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getBackCameraFirstId()I

    move-result p0

    return p0
.end method

.method public getFirstFrontCameraId()I
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    if-nez p0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 110
    :cond_0
    invoke-interface {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getFrontCameraFirstId()I

    move-result p0

    return p0
.end method

.method public getNumberOfCameras()I
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 94
    :cond_0
    invoke-interface {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraNum()I

    move-result p0

    return p0
.end method

.method public isBackFacingCamera(I)Z
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 130
    :cond_0
    invoke-interface {v0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraNum()I

    move-result v0

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    invoke-interface {v0, p1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 134
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isBackCamera()Z

    move-result p0

    return p0

    .line 131
    :cond_2
    :goto_0
    sget-object p0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera info not available:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1
.end method

.method public isFrontFacingCamera(I)Z
    .locals 3

    .line 115
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 118
    :cond_0
    invoke-interface {v0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraNum()I

    move-result v0

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    invoke-interface {v0, p1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 122
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo;->getCameraCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isFrontCamera()Z

    move-result p0

    return p0

    .line 119
    :cond_2
    :goto_0
    sget-object p0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera info not available:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1
.end method

.method public isUsingNewApi()Z
    .locals 0

    .line 222
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/CameraController;->mIsUsingNewApi:Z

    return p0
.end method

.method public onCameraDisabled(I)V
    .locals 0

    .line 153
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    if-eqz p0, :cond_0

    .line 154
    invoke-interface {p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onCameraDisabled(I)V

    :cond_0
    return-void
.end method

.method public onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 2

    .line 139
    sget-object v0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onCameraOpened"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 140
    iget v0, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraId()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 144
    :cond_0
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v0, -0x1

    .line 145
    iput v0, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    .line 146
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    if-eqz p0, :cond_1

    .line 147
    invoke-interface {p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onCameraOpened(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    :cond_1
    return-void
.end method

.method public onDeviceOpenFailure(ILjava/lang/String;)V
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    if-eqz p0, :cond_0

    .line 161
    invoke-interface {p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenFailure(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onDeviceOpenedAlready(ILjava/lang/String;)V
    .locals 0

    .line 167
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    if-eqz p0, :cond_0

    .line 168
    invoke-interface {p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onDeviceOpenedAlready(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReconnectionFailure(Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    if-eqz p0, :cond_0

    .line 175
    invoke-interface {p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onReconnectionFailure(Lcom/arcsoft/camera2/portability/CameraAgent;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public removeCallbackReceiver()V
    .locals 1

    const/4 v0, 0x0

    .line 226
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mCameraOpenCallback:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    return-void
.end method

.method public requestCamera(I)V
    .locals 4

    .line 182
    sget-object v0, Lcom/arcsoft/camera/app/CameraController;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestCamera, newId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 183
    iget v1, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_6

    if-ne v1, p1, :cond_0

    goto :goto_3

    .line 186
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    if-nez v1, :cond_1

    return-void

    .line 189
    :cond_1
    iput p1, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    .line 191
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    .line 193
    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v2, :cond_2

    .line 195
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraController;->mCallbackHandler:Landroid/os/Handler;

    invoke-static {v0, v1, p1, v2, p0}, Lcom/arcsoft/camera/app/CameraController;->checkAndOpenCamera(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgent;ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V

    goto :goto_2

    .line 196
    :cond_2
    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCameraId()I

    move-result v2

    if-ne v2, p1, :cond_4

    iget-boolean v2, p0, Lcom/arcsoft/camera/app/CameraController;->mIsUsingNewApi:Z

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    const-string p1, "reconnecting to use the existing camera"

    .line 208
    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 209
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mCallbackHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->reconnect(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V

    const/4 p1, 0x0

    .line 210
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    goto :goto_2

    :cond_4
    :goto_0
    const-string v2, "different camera already opened, closing then reopening"

    .line 197
    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 199
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/CameraController;->mIsUsingNewApi:Z

    if-eqz v0, :cond_5

    .line 200
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera2/portability/CameraAgent;->closeCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V

    goto :goto_1

    :cond_5
    xor-int/lit8 v0, v0, 0x1

    .line 203
    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    iget-object v3, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v2, v3, v0}, Lcom/arcsoft/camera2/portability/CameraAgent;->closeCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Z)V

    .line 205
    :goto_1
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraController;->mCallbackHandler:Landroid/os/Handler;

    invoke-static {v0, v1, p1, v2, p0}, Lcom/arcsoft/camera/app/CameraController;->checkAndOpenCamera(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgent;ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V

    .line 212
    :goto_2
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraAgent;->getCameraDeviceInfo()Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraDeviceInfo:Lcom/arcsoft/camera2/portability/CameraDeviceInfo;

    :cond_6
    :goto_3
    return-void
.end method

.method public setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent;->setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V

    .line 66
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraAgentNg:Lcom/arcsoft/camera2/portability/CameraAgent;

    if-eqz p0, :cond_0

    .line 67
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent;->setCameraDefaultExceptionCallback(Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;Landroid/os/Handler;)V

    :cond_0
    return-void
.end method

.method public setOneShotPreviewCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 0

    .line 259
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setOneShotPreviewCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    return-void
.end method

.method public setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraController;->mArcCameraProxy:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    return-void
.end method

.method public waitingForCamera()Z
    .locals 1

    .line 217
    iget p0, p0, Lcom/arcsoft/camera/app/CameraController;->mRequestingCameraId:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
