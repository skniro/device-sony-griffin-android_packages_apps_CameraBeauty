.class public Lcom/arcsoft/camera/VideoUI;
.super Ljava/lang/Object;
.source "VideoUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;
    }
.end annotation


# static fields
.field private static final HIDE_ZOOMBAR_DELAY:I = 0x7d0

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final UNSET:F


# instance fields
.field private mAspectRatio:F

.field private mCameraZoomMax:F

.field private final mContext:Landroid/content/Context;

.field private final mController:Lcom/arcsoft/camera/VideoController;

.field private mCurrentZoomRatio:F

.field private mEnableZoom:Z

.field private final mFocusUI:Lcom/arcsoft/camera/ui/FocusOverlay;

.field private final mHandler:Landroid/os/Handler;

.field private mIntentReviewBitmap:Landroid/graphics/Bitmap;

.field private mIntentReviewBitmapOrientation:I

.field private final mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

.field private final mOnValueChangeListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

.field private final mPreviewGestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private final mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

.field private final mQuickMotionView:Landroid/widget/TextView;

.field private final mRecordingTimeView:Landroid/widget/TextView;

.field private final mRootView:Landroid/view/View;

.field private final mRunnableHideZoomBar:Ljava/lang/Runnable;

.field private mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 37
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "VideoUI"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/VideoUI;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera/VideoController;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 2

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmapOrientation:I

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/arcsoft/camera/VideoUI;->mAspectRatio:F

    .line 59
    new-instance v0, Lcom/arcsoft/camera/VideoUI$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/VideoUI$1;-><init>(Lcom/arcsoft/camera/VideoUI;)V

    iput-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mPreviewGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/arcsoft/camera/VideoUI;->mEnableZoom:Z

    .line 69
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mHandler:Landroid/os/Handler;

    .line 73
    new-instance v1, Lcom/arcsoft/camera/VideoUI$2;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/VideoUI$2;-><init>(Lcom/arcsoft/camera/VideoUI;)V

    iput-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    .line 82
    new-instance v1, Lcom/arcsoft/camera/VideoUI$3;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/VideoUI$3;-><init>(Lcom/arcsoft/camera/VideoUI;)V

    iput-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mOnValueChangeListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

    .line 92
    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mContext:Landroid/content/Context;

    .line 93
    iput-object p2, p0, Lcom/arcsoft/camera/VideoUI;->mController:Lcom/arcsoft/camera/VideoController;

    .line 94
    iput-object p3, p0, Lcom/arcsoft/camera/VideoUI;->mRootView:Landroid/view/View;

    .line 95
    iput-object p4, p0, Lcom/arcsoft/camera/VideoUI;->mRecordingTimeView:Landroid/widget/TextView;

    .line 96
    iput-object p5, p0, Lcom/arcsoft/camera/VideoUI;->mQuickMotionView:Landroid/widget/TextView;

    const p2, 0x7f090138

    .line 98
    invoke-virtual {p3, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    const-string p4, "layout_inflater"

    .line 99
    invoke-virtual {p1, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    const p4, 0x7f0c007f

    invoke-virtual {p1, p4, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const p1, 0x7f090183

    .line 101
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/ui/PreviewOverlay;

    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    const p1, 0x7f0900dd

    .line 102
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/ui/FocusOverlay;

    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mFocusUI:Lcom/arcsoft/camera/ui/FocusOverlay;

    const p1, 0x7f09018f

    .line 104
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/ui/ImageViewEx;

    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/VideoUI;)Lcom/arcsoft/camera/VideoController;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mController:Lcom/arcsoft/camera/VideoController;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/VideoUI;)Lcom/arcsoft/camera/ui/ZoomBar;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/VideoUI;)Lcom/arcsoft/camera/ui/PreviewOverlay;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/VideoUI;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/arcsoft/camera/VideoUI;->hideZoomBarDelay()V

    return-void
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/VideoUI;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/arcsoft/camera/VideoUI;->mEnableZoom:Z

    return p0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/VideoUI;Z)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/VideoUI;->setupZoomBar(Z)V

    return-void
.end method

.method private hideZoomBarDelay()V
    .locals 3

    .line 375
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 376
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private setupZoomBar(Z)V
    .locals 7

    .line 321
    sget-object v0, Lcom/arcsoft/camera/VideoUI;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setupZoomBar, bLandscape: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 322
    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const-string v2, "setupZoomBar, leftMargin: "

    const v3, 0x7f070453

    const v4, 0x7f070454

    if-nez v1, :cond_1

    .line 323
    new-instance v1, Lcom/arcsoft/camera/ui/ZoomBar;

    iget-object v5, p0, Lcom/arcsoft/camera/VideoUI;->mContext:Landroid/content/Context;

    invoke-direct {v1, v5}, Lcom/arcsoft/camera/ui/ZoomBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/high16 v5, 0x3f800000    # 1.0f

    .line 324
    iget v6, p0, Lcom/arcsoft/camera/VideoUI;->mCameraZoomMax:F

    invoke-virtual {v1, v5, v6}, Lcom/arcsoft/camera/ui/ZoomBar;->init(FF)V

    .line 325
    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    iget v5, p0, Lcom/arcsoft/camera/VideoUI;->mCurrentZoomRatio:F

    invoke-virtual {v1, v5}, Lcom/arcsoft/camera/ui/ZoomBar;->setCurrentValue(F)V

    .line 326
    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    iget-object v5, p0, Lcom/arcsoft/camera/VideoUI;->mOnValueChangeListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

    invoke-virtual {v1, v5}, Lcom/arcsoft/camera/ui/ZoomBar;->setOnValueChangeListener(Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;)V

    .line 327
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x10

    .line 328
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 329
    iget-object v5, p0, Lcom/arcsoft/camera/VideoUI;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    invoke-static {v5, v3}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result p1

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 330
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 331
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mRootView:Landroid/view/View;

    check-cast p1, Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->setVisibility(I)V

    goto :goto_2

    .line 334
    :cond_1
    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/ZoomBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 335
    iget-object v5, p0, Lcom/arcsoft/camera/VideoUI;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    invoke-static {v5, v3}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result p1

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 336
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/ui/ZoomBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_2
    return-void
.end method


# virtual methods
.method public enableZoom(Z)V
    .locals 0

    .line 108
    iput-boolean p1, p0, Lcom/arcsoft/camera/VideoUI;->mEnableZoom:Z

    return-void
.end method

.method public getFocusUI()Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;
    .locals 0

    .line 150
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mFocusUI:Lcom/arcsoft/camera/ui/FocusOverlay;

    return-object p0
.end method

.method public getGestureListener()Landroid/view/GestureDetector$OnGestureListener;
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mPreviewGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    return-object p0
.end method

.method public getPreviewScreenSize()Landroid/graphics/Point;
    .locals 2

    .line 186
    new-instance v0, Landroid/graphics/Point;

    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mRootView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mRootView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public getTouchListener()Landroid/view/View$OnTouchListener;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public initializeZoom(Lcom/arcsoft/camera2/portability/CameraSettings;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V
    .locals 3

    if-eqz p2, :cond_1

    if-eqz p1, :cond_1

    .line 226
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p2, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 230
    :cond_0
    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxZoomRatioFunc()F

    move-result p2

    iput p2, p0, Lcom/arcsoft/camera/VideoUI;->mCameraZoomMax:F

    .line 231
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentZoomRatio()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/VideoUI;->mCurrentZoomRatio:F

    .line 232
    iget-object p2, p0, Lcom/arcsoft/camera/VideoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    iget v0, p0, Lcom/arcsoft/camera/VideoUI;->mCameraZoomMax:F

    new-instance v1, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;-><init>(Lcom/arcsoft/camera/VideoUI;Lcom/arcsoft/camera/VideoUI$1;)V

    invoke-virtual {p2, v0, p1, v1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->setupZoom(FFLcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;)V

    return-void

    .line 227
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->resetZoom()V

    return-void
.end method

.method public isEnableZoom()Z
    .locals 0

    .line 112
    iget-boolean p0, p0, Lcom/arcsoft/camera/VideoUI;->mEnableZoom:Z

    return p0
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 0

    .line 400
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/VideoUI;->setupZoomBar(Z)V

    return-void
.end method

.method public onPause()V
    .locals 1

    const/4 v0, 0x0

    .line 142
    iput v0, p0, Lcom/arcsoft/camera/VideoUI;->mAspectRatio:F

    .line 143
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    :cond_0
    return-void
.end method

.method public onPreviewFlipped()V
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mController:Lcom/arcsoft/camera/VideoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/VideoController;->updateCameraOrientation()V

    return-void
.end method

.method public onPreviewLayoutChanged(Landroid/view/View;IIIIIIII)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 381
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mController:Lcom/arcsoft/camera/VideoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/VideoController;->onPreviewUIReady()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 386
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mController:Lcom/arcsoft/camera/VideoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/VideoController;->onPreviewUIDestroyed()V

    .line 387
    sget-object p0, Lcom/arcsoft/camera/VideoUI;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "surfaceTexture is destroyed"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method public rotateUI(I)V
    .locals 8

    .line 285
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 286
    invoke-virtual {v0, p1, v1}, Lcom/arcsoft/camera/ui/ZoomBar;->rotateUI(IZ)V

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x10e

    goto :goto_0

    :cond_2
    const/16 v0, 0xb4

    goto :goto_0

    :cond_3
    const/16 v0, 0x5a

    .line 306
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/ImageViewEx;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    .line 307
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    if-eqz p1, :cond_5

    .line 308
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 309
    iget p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmapOrientation:I

    sub-int/2addr v0, p1

    int-to-float p1, v0

    invoke-virtual {v6, p1}, Landroid/graphics/Matrix;->preRotate(F)Z

    .line 310
    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 311
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ImageViewEx;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_5
    return-void
.end method

.method public setAspectRatio(F)V
    .locals 4

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    div-float p1, v0, p1

    .line 208
    :goto_0
    iget v0, p0, Lcom/arcsoft/camera/VideoUI;->mAspectRatio:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpl-double v0, v0, v2

    if-lez v0, :cond_2

    .line 209
    iput p1, p0, Lcom/arcsoft/camera/VideoUI;->mAspectRatio:F

    .line 210
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mController:Lcom/arcsoft/camera/VideoController;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/VideoController;->updatePreviewAspectRatio(F)V

    :cond_2
    return-void
.end method

.method public setPreviewSize(II)V
    .locals 0

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    if-le p1, p2, :cond_1

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    goto :goto_0

    :cond_1
    int-to-float p2, p2

    int-to-float p1, p1

    div-float p1, p2, p1

    .line 200
    :goto_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/VideoUI;->setAspectRatio(F)V

    return-void

    .line 191
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/VideoUI;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Preview size should not be 0."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public setQuickMotion(Ljava/lang/String;)V
    .locals 0

    .line 244
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mQuickMotionView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setRecordingTime(Ljava/lang/String;)V
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mRecordingTimeView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setRecordingTimeTextColor(I)V
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mRecordingTimeView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public shouldAutoAdjustBottomBar()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public shouldAutoAdjustTransformMatrixOnLayout()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public showFocusUI(Z)V
    .locals 0

    .line 254
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mFocusUI:Lcom/arcsoft/camera/ui/FocusOverlay;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 255
    :goto_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/FocusOverlay;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showRecordingUI(ZLjava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 216
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mRecordingTimeView:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mRecordingTimeView:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 218
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mRecordingTimeView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f100241

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    .line 219
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mQuickMotionView:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 221
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mRecordingTimeView:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f100242

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public showReviewUI(Landroid/graphics/Bitmap;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 261
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 262
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 264
    :cond_0
    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    .line 265
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/ImageViewEx;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 268
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/ImageViewEx;->setBackgroundColor(I)V

    .line 269
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_2

    .line 270
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p1, 0x0

    .line 271
    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    .line 274
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/ImageViewEx;->setVisibility(I)V

    .line 275
    iget-object p1, p0, Lcom/arcsoft/camera/VideoUI;->mIntentReviewImageView:Lcom/arcsoft/camera/ui/ImageViewEx;

    new-instance v0, Lcom/arcsoft/camera/VideoUI$4;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/VideoUI$4;-><init>(Lcom/arcsoft/camera/VideoUI;)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/ImageViewEx;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public showZoomBar(Z)V
    .locals 2

    .line 364
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    if-eqz v0, :cond_1

    .line 365
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_0

    .line 367
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->setVisibility(I)V

    goto :goto_0

    .line 369
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateZoomBar(F)V
    .locals 0

    .line 342
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    if-eqz p0, :cond_0

    .line 343
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->setCurrentValue(F)V

    :cond_0
    return-void
.end method

.method public zoomOnce(Z)V
    .locals 3

    .line 348
    iget-boolean v0, p0, Lcom/arcsoft/camera/VideoUI;->mEnableZoom:Z

    if-nez v0, :cond_0

    return-void

    .line 350
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v0, v0, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v1

    iget v1, v1, Lcom/arcsoft/camera/utils/Size;->height:I

    const/4 v2, 0x1

    if-le v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 351
    :goto_0
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/VideoUI;->setupZoomBar(Z)V

    .line 352
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/VideoUI;->showZoomBar(Z)V

    .line 353
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    .line 355
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ZoomBar;->zoomInOnce()V

    goto :goto_1

    .line 357
    :cond_2
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ZoomBar;->zoomOutOnce()V

    .line 360
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/arcsoft/camera/VideoUI;->hideZoomBarDelay()V

    return-void
.end method
