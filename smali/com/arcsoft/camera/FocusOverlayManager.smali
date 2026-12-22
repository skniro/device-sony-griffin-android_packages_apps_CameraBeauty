.class public Lcom/arcsoft/camera/FocusOverlayManager;
.super Ljava/lang/Object;
.source "FocusOverlayManager.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;,
        Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;,
        Lcom/arcsoft/camera/FocusOverlayManager$MyListener;
    }
.end annotation


# static fields
.field public static final AE_REGION_BOX:F

.field public static final AF_REGION_BOX:F

.field private static final CLEAR_FOCUS_UI_DELAY_MILLIS:I = 0x1f4

.field private static final FOCUSING:I = 0x1

.field private static final FOCUSING_SNAP_ON_FINISH:I = 0x2

.field private static final FOCUS_FAIL:I = 0x4

.field private static final FOCUS_IDLE:I = 0x0

.field private static final FOCUS_SUCCESS:I = 0x3

.field private static final MSG_CLEAR_TOUCH_FOCUS:I = 0x1

.field private static final MSG_RESET_TOUCH_FOCUS:I

.field private static final RESET_TOUCH_FOCUS_DELAY_TIME:I

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mAEAWBLock:Z

.field private mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

.field private final mController:Lcom/arcsoft/camera/app/AppController;

.field private final mDefFocusModes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;",
            ">;"
        }
    .end annotation
.end field

.field private mEnable:Z

.field private mFocusAreaList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation
.end field

.field private mFocusBackup:Ljava/lang/String;

.field private mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

.field private mFocusState:I

.field private final mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

.field private mInited:Z

.field private mLockAEAWB:Z

.field private final mMatrix:Landroid/graphics/Matrix;

.field private mMeteringArea:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation
.end field

.field private mMirror:Z

.field private mMovingFocusing:Z

.field private final mMyHandler:Landroid/os/Handler;

.field private final mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

.field private mOrientation:I

.field private mOverrideFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

.field private final mPreviewAreaRect:Landroid/graphics/Rect;

.field private final mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

.field private mSupportFocusArea:Z

.field private mSupportMeteringArea:Z

.field private mbShow:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "FocusOverlayMgr"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 34
    invoke-static {}, Lcom/arcsoft/camera/settings/Settings3A;->getFocusHoldMillis()I

    move-result v0

    sput v0, Lcom/arcsoft/camera/FocusOverlayManager;->RESET_TOUCH_FOCUS_DELAY_TIME:I

    .line 37
    invoke-static {}, Lcom/arcsoft/camera/settings/Settings3A;->getAutoFocusRegionWidth()F

    move-result v0

    sput v0, Lcom/arcsoft/camera/FocusOverlayManager;->AF_REGION_BOX:F

    .line 38
    invoke-static {}, Lcom/arcsoft/camera/settings/Settings3A;->getMeteringRegionWidth()F

    move-result v0

    sput v0, Lcom/arcsoft/camera/FocusOverlayManager;->AE_REGION_BOX:F

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;Ljava/util/List;Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera/FocusOverlayManager$MyListener;ZLandroid/os/Looper;Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/arcsoft/camera/app/AppController;",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;",
            ">;",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities;",
            "Lcom/arcsoft/camera/FocusOverlayManager$MyListener;",
            "Z",
            "Landroid/os/Looper;",
            "Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;",
            ")V"
        }
    .end annotation

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 49
    iput v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mOrientation:I

    .line 50
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    const/4 v1, 0x1

    .line 51
    iput-boolean v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mEnable:Z

    .line 52
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMovingFocusing:Z

    .line 53
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportFocusArea:Z

    .line 54
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportMeteringArea:Z

    .line 55
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mLockAEAWB:Z

    .line 56
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mAEAWBLock:Z

    .line 57
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMirror:Z

    const/4 v2, 0x0

    .line 58
    iput-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    .line 59
    iput-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    .line 117
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v0, v0, v0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    .line 120
    iput-boolean v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mbShow:Z

    .line 123
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    .line 124
    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 126
    new-instance p1, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;

    invoke-direct {p1, p0, p6}, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;-><init>(Lcom/arcsoft/camera/FocusOverlayManager;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    .line 127
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMatrix:Landroid/graphics/Matrix;

    .line 128
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mDefFocusModes:Ljava/util/List;

    .line 130
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera/FocusOverlayManager;->updateCapabilities(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 131
    iput-object p4, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    .line 132
    invoke-virtual {p0, p5}, Lcom/arcsoft/camera/FocusOverlayManager;->setMirror(Z)V

    .line 133
    iput-object p7, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/FocusOverlayManager;)Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/FocusOverlayManager;)Landroid/graphics/Rect;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/FocusOverlayManager;)I
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/FocusOverlayManager;)I
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAERegionEdge()I

    move-result p0

    return p0
.end method

.method static synthetic access$402(Lcom/arcsoft/camera/FocusOverlayManager;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$502(Lcom/arcsoft/camera/FocusOverlayManager;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    return-object p1
.end method

.method private autoFocus(I)V
    .locals 1

    .line 757
    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    if-eqz v0, :cond_0

    return-void

    .line 760
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 761
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->autoFocus()V

    .line 762
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    .line 763
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private calculateTapArea(IIILandroid/graphics/Rect;)V
    .locals 3

    .line 698
    div-int/lit8 v0, p3, 0x2

    sub-int/2addr p1, v0

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, p3

    invoke-static {p1, v1, v2}, Lcom/arcsoft/camera/utils/CameraUtils;->clamp(III)I

    move-result p1

    sub-int/2addr p2, v0

    .line 699
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, p3

    invoke-static {p2, v0, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->clamp(III)I

    move-result p2

    .line 701
    new-instance v0, Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float v2, p2

    add-int/2addr p1, p3

    int-to-float p1, p1

    add-int/2addr p2, p3

    int-to-float p2, p2

    invoke-direct {v0, v1, v2, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 702
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 703
    invoke-static {v0, p4}, Lcom/arcsoft/camera/utils/CameraUtils;->rectFToRect(Landroid/graphics/RectF;Landroid/graphics/Rect;)V

    return-void
.end method

.method private checkCancelAutoFocus()V
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 397
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->cancelAutoFocus()V

    :cond_1
    return-void
.end method

.method private checkFocusMode()V
    .locals 3

    .line 590
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-nez v0, :cond_1

    .line 591
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mDefFocusModes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 592
    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 594
    iput-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 595
    sget-object p0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "selected supported focus mode from default list"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private focusUiDefault()V
    .locals 3

    .line 644
    sget-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "focusUiUpdate mFocusState = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mFocusMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 645
    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 646
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->onFocusSucceeded()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 648
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->onFocusFailed()V

    :cond_1
    :goto_0
    return-void
.end method

.method private focusUiFocusing()V
    .locals 2

    .line 637
    sget-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "focusUiUpdate mFocusState == FOCUSING"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 638
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->onFocusStarted()V

    .line 639
    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    .line 640
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->pauseFaceDetection()V

    :cond_0
    return-void
.end method

.method private focusUiIdle()V
    .locals 1

    .line 630
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 631
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    goto :goto_0

    .line 633
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->onFocusStarted()V

    :goto_0
    return-void
.end method

.method private getAERegionEdge()I
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    sget v0, Lcom/arcsoft/camera/FocusOverlayManager;->AE_REGION_BOX:F

    mul-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private getAFRegionEdge()I
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    sget v0, Lcom/arcsoft/camera/FocusOverlayManager;->AF_REGION_BOX:F

    mul-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private helpAutoFocusMoving(Z)V
    .locals 6

    if-eqz p1, :cond_0

    .line 304
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result v4

    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAERegionEdge()I

    move-result v5

    invoke-interface/range {v0 .. v5}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->setFocusPosition(IIZII)V

    .line 305
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->onFocusStarted()V

    .line 306
    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMovingFocusing:Z

    goto :goto_0

    .line 307
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMovingFocusing:Z

    if-eqz v0, :cond_1

    .line 308
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->onFocusSucceeded()V

    .line 309
    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMovingFocusing:Z

    .line 311
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    new-instance v0, Lcom/arcsoft/camera/FocusOverlayManager$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/FocusOverlayManager$1;-><init>(Lcom/arcsoft/camera/FocusOverlayManager;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private initAreaInSingleTap(II)V
    .locals 1

    .line 402
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportFocusArea:Z

    if-eqz v0, :cond_0

    .line 403
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->initializeFocusAreas(II)V

    .line 406
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportMeteringArea:Z

    if-eqz v0, :cond_1

    .line 407
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->initializeMeteringAreas(II)V

    :cond_1
    return-void
.end method

.method private initializeFocusAreas(II)V
    .locals 4

    .line 343
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 344
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    .line 345
    new-instance v1, Landroid/hardware/Camera$Area;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/hardware/Camera$Area;-><init>(Landroid/graphics/Rect;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 348
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/Camera$Area;

    iget-object v1, v1, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->calculateTapArea(IIILandroid/graphics/Rect;)V

    return-void
.end method

.method private initializeMeteringAreas(II)V
    .locals 4

    .line 353
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    if-nez v0, :cond_0

    .line 354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    .line 355
    new-instance v1, Landroid/hardware/Camera$Area;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/hardware/Camera$Area;-><init>(Landroid/graphics/Rect;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 358
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAERegionEdge()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/Camera$Area;

    iget-object v1, v1, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->calculateTapArea(IIILandroid/graphics/Rect;)V

    return-void
.end method

.method private isEnableSingleTag()Z
    .locals 3

    .line 384
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mEnable:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 388
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->getFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->needAutoFocusCall(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method private lockAEAWB()V
    .locals 1

    .line 206
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mLockAEAWB:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mAEAWBLock:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 207
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mAEAWBLock:Z

    .line 208
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->setFocusParam()V

    :cond_0
    return-void
.end method

.method private setMatrix()V
    .locals 4

    .line 375
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-eqz v0, :cond_0

    .line 376
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 377
    iget-boolean v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMirror:Z

    iget v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mOrientation:I

    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getPreviewRect()Landroid/graphics/Rect;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/arcsoft/camera/utils/CameraUtils;->prepareMatrix(Landroid/graphics/Matrix;ZILandroid/graphics/Rect;)V

    .line 378
    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    const/4 v0, 0x1

    .line 379
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    :cond_0
    return-void
.end method

.method private unlockAEAWB()V
    .locals 2

    .line 327
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mLockAEAWB:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mAEAWBLock:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    .line 328
    iput-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mAEAWBLock:Z

    .line 329
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->setFocusParam()V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancelAutoFocus()V
    .locals 2

    .line 535
    sget-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Cancel autofocus."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 537
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->cancelAutoFocus()V

    .line 538
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->resetTouchFocus()V

    const/4 v0, 0x0

    .line 539
    iput v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 540
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    .line 541
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public capture()V
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->capture()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 550
    iput v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 551
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public clearFocus()V
    .locals 0

    .line 322
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    if-eqz p0, :cond_0

    .line 323
    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    :cond_0
    return-void
.end method

.method public clickUnlockAEAWB()V
    .locals 0

    .line 412
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->unlockAEAWB()V

    .line 413
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->checkCancelAutoFocus()V

    return-void
.end method

.method public focusAndCapture(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V
    .locals 7

    .line 223
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    if-nez v0, :cond_0

    .line 224
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->captureReturnShowUI()V

    return-void

    .line 228
    :cond_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/FocusOverlayManager;->needAutoFocusCall(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 229
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->capture()V

    return-void

    .line 233
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result v4

    .line 234
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAERegionEdge()I

    move-result v5

    .line 235
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr p1, v1

    const/4 v6, 0x2

    div-int/lit8 v1, p1, 0x2

    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, v2

    div-int/lit8 v2, p1, 0x2

    const/4 v3, 0x0

    invoke-interface/range {v0 .. v5}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->setFocusPosition(IIZII)V

    .line 238
    iget p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    goto :goto_0

    .line 249
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->capture()V

    goto :goto_0

    .line 244
    :cond_3
    iput v6, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    goto :goto_0

    .line 240
    :cond_4
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "autoFocusAndCapture."

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 241
    invoke-direct {p0, v6}, Lcom/arcsoft/camera/FocusOverlayManager;->autoFocus(I)V

    :goto_0
    return-void
.end method

.method public focusUiUpdate()V
    .locals 2

    .line 613
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mbShow:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->hasFaces()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 616
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 625
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiDefault()V

    goto :goto_0

    .line 622
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiFocusing()V

    goto :goto_0

    .line 618
    :cond_2
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiIdle()V

    :cond_3
    :goto_0
    return-void
.end method

.method public getAeAwbLock()Z
    .locals 0

    .line 739
    iget-boolean p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mAEAWBLock:Z

    return p0
.end method

.method public getFocusArea(II)Landroid/graphics/Rect;
    .locals 2

    .line 603
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 604
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result v1

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->calculateTapArea(IIILandroid/graphics/Rect;)V

    return-object v0
.end method

.method public getFocusAreas()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation

    .line 609
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    return-object p0
.end method

.method public getFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
    .locals 4

    .line 556
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mOverrideFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-eqz v0, :cond_0

    .line 557
    iput-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 558
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "returning override focus: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mOverrideFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 559
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mOverrideFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0

    .line 561
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    if-nez v0, :cond_1

    .line 562
    sget-object p0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "no capabilities, returning default AUTO focus mode"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 563
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0

    .line 566
    :cond_1
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportFocusArea:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 567
    sget-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "in tap to focus, returning AUTO focus mode"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 569
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    iput-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    goto :goto_0

    .line 571
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_focusmode_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 572
    sget-object v1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stored focus setting for camera: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 574
    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->focusModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 575
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "focus mode resolved from setting: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 576
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->checkFocusMode()V

    .line 578
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 580
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 582
    sget-object p1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    goto :goto_1

    .line 584
    :cond_3
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    .line 587
    :cond_4
    :goto_1
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-object p0
.end method

.method public getMeteringAreas()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation

    .line 671
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    return-object p0
.end method

.method public getMeteringAreasCustom(II)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation

    .line 676
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 678
    new-instance v1, Landroid/hardware/Camera$Area;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/hardware/Camera$Area;-><init>(Landroid/graphics/Rect;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 679
    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v1, v3

    double-to-int v1, v1

    const/4 v2, 0x0

    .line 681
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/Camera$Area;

    iget-object v2, v2, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    invoke-direct {p0, p1, p2, v1, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->calculateTapArea(IIILandroid/graphics/Rect;)V

    return-object v0
.end method

.method public getPreviewRect()Landroid/graphics/Rect;
    .locals 1

    .line 362
    new-instance v0, Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-direct {v0, p0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public getmFocusAreasCustom(II)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Area;",
            ">;"
        }
    .end annotation

    .line 687
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 689
    new-instance v1, Landroid/hardware/Camera$Area;

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/hardware/Camera$Area;-><init>(Landroid/graphics/Rect;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 690
    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x3fc999999999999aL    # 0.2

    mul-double/2addr v1, v3

    double-to-int v1, v1

    const/4 v2, 0x0

    .line 692
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/Camera$Area;

    iget-object v2, v2, Landroid/hardware/Camera$Area;->rect:Landroid/graphics/Rect;

    invoke-direct {p0, p1, p2, v1, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->calculateTapArea(IIILandroid/graphics/Rect;)V

    return-object v0
.end method

.method public isFocusCompleted()Z
    .locals 1

    .line 707
    iget p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public isFocusingSnapOnFinish()Z
    .locals 1

    .line 711
    iget p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public needAutoFocusCall(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z
    .locals 0

    .line 743
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->INFINITY:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-eq p1, p0, :cond_0

    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->FIXED:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-eq p1, p0, :cond_0

    sget-object p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->EDOF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onAutoFocus(ZZZ)V
    .locals 5

    .line 257
    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v1, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x4

    if-eq v0, v1, :cond_2

    const/4 p2, 0x2

    if-eq v0, p2, :cond_0

    goto :goto_1

    :cond_0
    if-nez p1, :cond_1

    move v2, v3

    .line 273
    :cond_1
    iput v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 274
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    .line 275
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->capture()V

    goto :goto_1

    .line 261
    :cond_2
    sget-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onAutoFocus focused = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", btnPressed = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    move v2, v3

    .line 262
    :goto_0
    iput v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 263
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    if-eqz p2, :cond_4

    if-nez p3, :cond_4

    .line 269
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->lockAEAWB()V

    :cond_4
    :goto_1
    return-void
.end method

.method public onAutoFocusMoving(Z)V
    .locals 3

    .line 283
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mbShow:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 288
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAutoFocusMoving mMovingFocusing = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMovingFocusing:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", moving = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mFocusState = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 290
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->hasFaces()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 291
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    return-void

    .line 295
    :cond_1
    iget v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    if-eqz v0, :cond_2

    return-void

    .line 299
    :cond_2
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/FocusOverlayManager;->helpAutoFocusMoving(Z)V

    return-void

    .line 284
    :cond_3
    :goto_0
    sget-object p0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAutoFocusMoving moving = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onCameraReleased()V
    .locals 0

    .line 545
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->onPreviewStopped()V

    return-void
.end method

.method public onFaceFocus(II)V
    .locals 2

    .line 464
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->unlockAEAWB()V

    .line 465
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->checkCancelAutoFocus()V

    .line 467
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 471
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->initAreaInSingleTap(II)V

    .line 472
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->setFocusParam()V

    .line 474
    iget-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportFocusArea:Z

    if-nez p1, :cond_1

    .line 475
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "onFaceFocus !mSupportFocusArea"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 476
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    .line 477
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    if-eqz p1, :cond_3

    const/4 p2, 0x0

    .line 478
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 479
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    sget p1, Lcom/arcsoft/camera/FocusOverlayManager;->RESET_TOUCH_FOCUS_DELAY_TIME:I

    int-to-long v0, p1

    invoke-virtual {p0, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 482
    :cond_1
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "onFaceFocus autoFocus"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 483
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object p2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 484
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    const-string v0, "pref_camera_focusmode_key"

    invoke-virtual {p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusBackup:Ljava/lang/String;

    .line 485
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x1

    .line 488
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/FocusOverlayManager;->autoFocus(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onLongPress(II)V
    .locals 7

    .line 494
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->isEnableSingleTag()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 498
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->checkCancelAutoFocus()V

    .line 500
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 504
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->initAreaInSingleTap(II)V

    .line 506
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result v5

    .line 507
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAERegionEdge()I

    move-result v6

    .line 508
    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    const/4 v4, 0x0

    move v2, p1

    move v3, p2

    invoke-interface/range {v1 .. v6}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->setFocusPosition(IIZII)V

    .line 510
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->stopFaceDetection()V

    .line 511
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->setFocusParam()V

    .line 512
    iget-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportFocusArea:Z

    if-nez p1, :cond_2

    .line 513
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "onSingleTapUp !mSupportFocusArea"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 514
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    .line 515
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    if-eqz p1, :cond_4

    const/4 p2, 0x0

    .line 516
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 517
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    sget p1, Lcom/arcsoft/camera/FocusOverlayManager;->RESET_TOUCH_FOCUS_DELAY_TIME:I

    int-to-long v0, p1

    invoke-virtual {p0, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 520
    :cond_2
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "onSingleTapUp autoFocus"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 521
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object p2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 522
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    const-string v0, "pref_camera_focusmode_key"

    invoke-virtual {p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusBackup:Ljava/lang/String;

    .line 523
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x1

    .line 525
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/FocusOverlayManager;->autoFocus(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 5

    .line 171
    invoke-static {p1}, Lcom/arcsoft/camera/utils/CameraUtils;->rectFToRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;

    move-result-object p1

    .line 172
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->isRatio4x3(II)Z

    .line 174
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    const v2, 0x7f0703f4

    const v3, 0x7f0703f3

    if-ne v0, v1, :cond_2

    .line 175
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0703b8

    goto :goto_0

    :cond_0
    const v1, 0x7f0703ba

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    .line 177
    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v4

    if-eqz v4, :cond_1

    move v2, v3

    :cond_1
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->top:I

    goto :goto_2

    .line 179
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->isRatio4x3(II)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 180
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const v3, 0x7f0703bc

    :goto_1
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    goto :goto_2

    .line 183
    :cond_4
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_5

    move v2, v3

    :cond_5
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 187
    :goto_2
    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    iget v1, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    .line 189
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/FocusOverlayManager;->setPreviewRect(Landroid/graphics/Rect;)V

    .line 190
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public onPreviewStarted()V
    .locals 1

    const/4 v0, 0x0

    .line 530
    iput v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 531
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->resetTouchFocus()V

    return-void
.end method

.method public onPreviewStopped()V
    .locals 1

    const/4 v0, 0x0

    .line 716
    iput v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 717
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    return-void
.end method

.method public onShutterUp(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V
    .locals 1

    .line 213
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    if-eqz v0, :cond_2

    .line 214
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/FocusOverlayManager;->needAutoFocusCall(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 216
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->cancelAutoFocus()V

    .line 218
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->unlockAEAWB()V

    :cond_2
    return-void
.end method

.method public onSingleTapUp(IIZ)V
    .locals 7

    .line 418
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->isEnableSingleTag()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 422
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->hasFaces()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 426
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->unlockAEAWB()V

    .line 427
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->checkCancelAutoFocus()V

    .line 429
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    .line 433
    :cond_2
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->initAreaInSingleTap(II)V

    .line 436
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result v5

    .line 437
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAERegionEdge()I

    move-result v6

    .line 438
    iget-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    const/4 v4, 0x0

    move v2, p1

    move v3, p2

    invoke-interface/range {v1 .. v6}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->setFocusPosition(IIZII)V

    .line 440
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->stopFaceDetection()V

    .line 441
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->setFocusParam()V

    .line 443
    iget-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportFocusArea:Z

    if-nez p1, :cond_3

    .line 444
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "onSingleTapUp !mSupportFocusArea"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 445
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusUiUpdate()V

    if-nez p3, :cond_5

    .line 447
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    if-eqz p1, :cond_5

    const/4 p2, 0x0

    .line 448
    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    .line 449
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    sget p1, Lcom/arcsoft/camera/FocusOverlayManager;->RESET_TOUCH_FOCUS_DELAY_TIME:I

    int-to-long v0, p1

    invoke-virtual {p0, p2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 453
    :cond_3
    sget-object p1, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "onSingleTapUp autoFocus"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 454
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object p2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 455
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    const-string p3, "pref_camera_focusmode_key"

    invoke-virtual {p1, p2, p3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusBackup:Ljava/lang/String;

    .line 456
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, p3, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 p1, 0x1

    .line 458
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/FocusOverlayManager;->autoFocus(I)V

    :cond_5
    :goto_0
    return-void
.end method

.method public overrideFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V
    .locals 0

    .line 731
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mOverrideFocusMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    return-void
.end method

.method public removeMessages()V
    .locals 1

    .line 721
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public removeResetTouchFocusMsg()V
    .locals 1

    const/4 v0, 0x3

    .line 726
    iput v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 727
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public resetTouchFocus()V
    .locals 8

    .line 652
    iget-boolean v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mInited:Z

    if-nez v0, :cond_0

    return-void

    .line 655
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/FocusOverlayManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "resetTouchFocus"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 657
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusBackup:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 658
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSettingsMgr:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusBackup:Ljava/lang/String;

    const-string v4, "pref_camera_focusmode_key"

    invoke-virtual {v0, v2, v4, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    iput-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusBackup:Ljava/lang/String;

    .line 662
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    .line 663
    iget-object v2, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    const/4 v5, 0x1

    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAFRegionEdge()I

    move-result v6

    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAERegionEdge()I

    move-result v7

    invoke-interface/range {v2 .. v7}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->setFocusPosition(IIZII)V

    .line 664
    iput-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMeteringArea:Ljava/util/List;

    .line 665
    iput-object v1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusAreaList:Ljava/util/List;

    .line 667
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMyListener:Lcom/arcsoft/camera/FocusOverlayManager$MyListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$MyListener;->setFocusParam()V

    return-void
.end method

.method public setAeAwbLock(Z)V
    .locals 0

    .line 735
    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mAEAWBLock:Z

    return-void
.end method

.method public setDisplayOrientation(I)V
    .locals 0

    .line 370
    iput p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mOrientation:I

    .line 371
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->setMatrix()V

    return-void
.end method

.method public setMirror(Z)V
    .locals 0

    .line 194
    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mMirror:Z

    .line 195
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->setMatrix()V

    return-void
.end method

.method public setPreviewRect(Landroid/graphics/Rect;)V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mPreviewAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 201
    invoke-direct {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->setMatrix()V

    :cond_0
    return-void
.end method

.method public setTouchFocusEnable(Z)V
    .locals 0

    .line 366
    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mEnable:Z

    return-void
.end method

.method public showHideFocusUI(Z)V
    .locals 0

    .line 749
    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mbShow:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 751
    iput p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusState:I

    .line 752
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    :cond_0
    return-void
.end method

.method public updateCapabilities(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 162
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 163
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportFocusArea:Z

    .line 164
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mSupportMeteringArea:Z

    .line 165
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_EXPOSURE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_WHITE_BALANCE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lcom/arcsoft/camera/FocusOverlayManager;->mLockAEAWB:Z

    :cond_2
    return-void
.end method
