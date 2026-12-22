.class public Lcom/arcsoft/camera/PhotoUI;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener;
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;
.implements Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;
.implements Landroid/view/View$OnClickListener;
.implements Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;
.implements Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;,
        Lcom/arcsoft/camera/PhotoUI$DecodeTask;,
        Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;
    }
.end annotation


# static fields
.field private static final DOWN_SAMPLE_FACTOR:I = 0x4

.field private static final HIDE_DELAY:I = 0xbb8

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final MSG_DIALOG:I = 0x401

.field private static final MSG_MEMORY:I = 0x402

.field private static final UNSET:F


# instance fields
.field private dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

.field private gpsTemperLayout:Landroid/view/View;

.field private gpsView:Landroid/widget/ImageView;

.field private final mActivity:Landroid/app/Activity;

.field private final mAppController:Lcom/arcsoft/camera/app/AppController;

.field private mAspectRatio:F

.field private mAutoReviewLayout:Landroid/widget/RelativeLayout;

.field private mAutoViewBmp:Landroid/graphics/Bitmap;

.field private mAutoViewImage:Landroid/widget/ImageView;

.field private mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

.field private mCaptureProgressBar:Landroid/widget/ProgressBar;

.field private final mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

.field private mCurrentOrientation:I

.field private mCurrentZoomRatio:F

.field private mEnableZoom:Z

.field private final mFaceView:Lcom/arcsoft/camera/ui/FaceView;

.field private final mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

.field private final mHandler:Landroid/os/Handler;

.field private mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

.field private mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

.field private mIntentReviewBitmap:Landroid/graphics/Bitmap;

.field private mIntentReviewBitmapOrientation:I

.field private mIntentReviewDecodeTask:Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;

.field private final mOnValueChangeListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

.field private final mPhotoController:Lcom/arcsoft/camera/PhotoController;

.field private final mPreviewGestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private mPreviewHeight:I

.field private mPreviewOnTouchListener:Landroid/view/View$OnTouchListener;

.field private final mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

.field private mPreviewRect:Landroid/graphics/Rect;

.field private mPreviewWidth:I

.field private final mProgressDialog:Landroid/app/ProgressDialog;

.field private final mRootView:Landroid/widget/FrameLayout;

.field private mRunnableForNextFrame:Ljava/lang/Runnable;

.field private final mRunnableHideAutoView:Ljava/lang/Runnable;

.field private final mRunnableHideZoomBar:Ljava/lang/Runnable;

.field private mRunnableSetFaceResult:Ljava/lang/Runnable;

.field private mSceneView:Landroid/widget/TextView;

.field private mShowZoomUI:Z

.field private mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

.field private mZoomMax:F

.field private thermalView:Landroid/widget/ImageView;

.field private toastBottom:I

.field private toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 68
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "PhotoUI"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/PhotoUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;Lcom/arcsoft/camera/PhotoController;Landroid/widget/FrameLayout;)V
    .locals 5

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 85
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableForNextFrame:Ljava/lang/Runnable;

    .line 88
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    const/4 v1, 0x0

    .line 91
    iput v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastBottom:I

    .line 92
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    .line 93
    iput v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewWidth:I

    .line 94
    iput v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewHeight:I

    const/4 v2, 0x0

    .line 95
    iput v2, p0, Lcom/arcsoft/camera/PhotoUI;->mAspectRatio:F

    .line 98
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    .line 99
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    const/4 v2, 0x1

    .line 100
    iput-boolean v2, p0, Lcom/arcsoft/camera/PhotoUI;->mShowZoomUI:Z

    .line 101
    new-instance v3, Lcom/arcsoft/camera/PhotoUI$1;

    invoke-direct {v3, p0}, Lcom/arcsoft/camera/PhotoUI$1;-><init>(Lcom/arcsoft/camera/PhotoUI;)V

    iput-object v3, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    .line 120
    new-instance v3, Lcom/arcsoft/camera/PhotoUI$2;

    invoke-direct {v3, p0}, Lcom/arcsoft/camera/PhotoUI$2;-><init>(Lcom/arcsoft/camera/PhotoUI;)V

    iput-object v3, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewOnTouchListener:Landroid/view/View$OnTouchListener;

    .line 136
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewBmp:Landroid/graphics/Bitmap;

    .line 138
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewDecodeTask:Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;

    .line 139
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    .line 140
    iput v1, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewBitmapOrientation:I

    .line 141
    iput v1, p0, Lcom/arcsoft/camera/PhotoUI;->mCurrentOrientation:I

    .line 144
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    iput-object v3, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    .line 147
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableSetFaceResult:Ljava/lang/Runnable;

    .line 149
    iput-boolean v1, p0, Lcom/arcsoft/camera/PhotoUI;->mEnableZoom:Z

    .line 150
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    .line 152
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    .line 156
    new-instance v0, Lcom/arcsoft/camera/PhotoUI$3;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/PhotoUI$3;-><init>(Lcom/arcsoft/camera/PhotoUI;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    .line 165
    new-instance v0, Lcom/arcsoft/camera/PhotoUI$4;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/PhotoUI$4;-><init>(Lcom/arcsoft/camera/PhotoUI;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mOnValueChangeListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

    .line 1159
    new-instance v0, Lcom/arcsoft/camera/PhotoUI$7;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/PhotoUI$7;-><init>(Lcom/arcsoft/camera/PhotoUI;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideAutoView:Ljava/lang/Runnable;

    .line 176
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 177
    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    .line 178
    iput-object p2, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    .line 179
    iput-object p3, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    const p2, 0x7f090138

    .line 181
    invoke-virtual {p3, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 182
    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0c0074

    invoke-virtual {v3, v4, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const p2, 0x7f0900dd

    .line 184
    invoke-virtual {p3, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    iput-object p2, p0, Lcom/arcsoft/camera/PhotoUI;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    const p2, 0x7f090183

    .line 185
    invoke-virtual {p3, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/arcsoft/camera/ui/PreviewOverlay;

    iput-object p2, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    const p2, 0x7f09009d

    .line 186
    invoke-virtual {p3, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/arcsoft/camera/ui/CountDownView;

    iput-object p2, p0, Lcom/arcsoft/camera/PhotoUI;->mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

    const v2, 0x7f09007b

    .line 188
    invoke-virtual {p3, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mCaptureProgressBar:Landroid/widget/ProgressBar;

    .line 191
    new-instance v2, Landroid/app/ProgressDialog;

    invoke-direct {v2, v0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mProgressDialog:Landroid/app/ProgressDialog;

    const v3, 0x7f1001e6

    .line 192
    invoke-virtual {v0, v3}, Landroid/app/Activity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 193
    invoke-virtual {v2, v1}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    const/16 v1, 0x701

    .line 195
    invoke-static {v2, v1}, Lcom/arcsoft/camera/utils/JUtils;->updateDialogNavBar(Landroid/app/Dialog;I)V

    const v1, 0x7f0900cf

    .line 196
    invoke-virtual {p3, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/arcsoft/camera/ui/FaceView;

    iput-object p3, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    .line 197
    invoke-virtual {p3, p1}, Lcom/arcsoft/camera/ui/FaceView;->setAppController(Lcom/arcsoft/camera/app/AppController;)V

    .line 198
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->initAutoReviewLayout()V

    .line 200
    new-instance p3, Lcom/arcsoft/camera/ui/DialogManager;

    invoke-direct {p3, v0}, Lcom/arcsoft/camera/ui/DialogManager;-><init>(Landroid/app/Activity;)V

    iput-object p3, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    .line 201
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->initWarningIndicators()V

    .line 202
    check-cast v0, Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/CameraActivity;->setBatterChangeCallback(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V

    .line 203
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->initGPSThermalIndicators()V

    .line 205
    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p0

    const-string p1, "default_scope"

    const-string p3, "pref_shutter_sound_key"

    invoke-virtual {p0, p1, p3}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 207
    invoke-virtual {p2, p0}, Lcom/arcsoft/camera/ui/CountDownView;->setPlaySound(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/PhotoUI;)Landroid/graphics/Rect;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/PhotoUI;)Landroid/widget/ImageView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewImage:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera/PhotoUI;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera/PhotoUI;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/arcsoft/camera/PhotoUI;->mEnableZoom:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/arcsoft/camera/PhotoUI;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->showZoomDisableToast()V

    return-void
.end method

.method static synthetic access$1500(Lcom/arcsoft/camera/PhotoUI;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/arcsoft/camera/PhotoUI;->mShowZoomUI:Z

    return p0
.end method

.method static synthetic access$1600(Lcom/arcsoft/camera/PhotoUI;Z)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->setupZoomBar(Z)V

    return-void
.end method

.method static synthetic access$1700(Lcom/arcsoft/camera/PhotoUI;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->hideFocusUI()V

    return-void
.end method

.method static synthetic access$1800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/FaceView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/arcsoft/camera/PhotoUI;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->revealFocusUI()V

    return-void
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/ZoomBar;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/DialogManager;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/PreviewOverlay;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    return-object p0
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/PhotoUI;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->hideZoomBarDelay()V

    return-void
.end method

.method static synthetic access$502(Lcom/arcsoft/camera/PhotoUI;I)I
    .locals 0

    .line 64
    iput p1, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewBitmapOrientation:I

    return p1
.end method

.method static synthetic access$602(Lcom/arcsoft/camera/PhotoUI;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method static synthetic access$702(Lcom/arcsoft/camera/PhotoUI;Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;)Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewDecodeTask:Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;

    return-object p1
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/app/AppController;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    return-object p0
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method private hideAutoViewDelay()V
    .locals 3

    .line 1169
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideAutoView:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1170
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideAutoView:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private hideFocusUI()V
    .locals 1

    .line 867
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    if-eqz v0, :cond_0

    .line 868
    invoke-interface {v0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->resumeFaceDetection()V

    .line 869
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    :cond_0
    return-void
.end method

.method private hideZoomBarDelay()V
    .locals 3

    .line 862
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 863
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private initAutoReviewLayout()V
    .locals 3

    .line 396
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f09018f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewImage:Landroid/widget/ImageView;

    .line 397
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f090190

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    .line 398
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewImage:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    const v2, 0x7f10003f

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 400
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getSystemNavigationBarHeight(Landroid/content/Context;)I

    move-result v0

    .line 402
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v1

    new-instance v2, Lcom/arcsoft/camera/PhotoUI$5;

    invoke-direct {v2, p0, v0}, Lcom/arcsoft/camera/PhotoUI$5;-><init>(Lcom/arcsoft/camera/PhotoUI;I)V

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->addPreviewAreaChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    return-void
.end method

.method private initGPSThermalIndicators()V
    .locals 3

    .line 589
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    const v1, 0x7f0c0034

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsTemperLayout:Landroid/view/View;

    .line 590
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x50

    .line 592
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 593
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070145

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 594
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070146

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 595
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->gpsTemperLayout:Landroid/view/View;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsTemperLayout:Landroid/view/View;

    const v1, 0x7f0900e6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsView:Landroid/widget/ImageView;

    .line 598
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsTemperLayout:Landroid/view/View;

    const v1, 0x7f0900ef

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->thermalView:Landroid/widget/ImageView;

    .line 599
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_recordlocation_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 601
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsView:Landroid/widget/ImageView;

    const v1, 0x7f080116

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 602
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 603
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsView:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/AnimationDrawable;

    .line 604
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V

    .line 605
    invoke-virtual {p0}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 606
    invoke-virtual {p0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_0
    return-void
.end method

.method private initWarningIndicators()V
    .locals 3

    .line 583
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    if-nez v0, :cond_0

    .line 584
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;-><init>(Landroid/content/Context;Landroid/widget/FrameLayout;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    :cond_0
    return-void
.end method

.method private revealFocusUI()V
    .locals 0

    .line 874
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    if-eqz p0, :cond_0

    .line 875
    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->pauseFaceDetection()V

    :cond_0
    return-void
.end method

.method private rotateGPSUI(I)V
    .locals 3

    const/16 v0, -0x5a

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_4

    :cond_0
    move v0, v1

    goto :goto_1

    .line 1321
    :cond_1
    iget p1, p0, Lcom/arcsoft/camera/PhotoUI;->mCurrentOrientation:I

    if-ne p1, v0, :cond_2

    const/16 p1, -0xb4

    goto :goto_0

    :cond_2
    const/16 p1, 0xb4

    :goto_0
    move v0, p1

    goto :goto_1

    :cond_3
    const/16 v0, 0x5a

    .line 1331
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->gpsView:Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    .line 1333
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->gpsView:Landroid/widget/ImageView;

    int-to-float v1, v0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 1336
    :cond_5
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->thermalView:Landroid/widget/ImageView;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_6

    .line 1338
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->thermalView:Landroid/widget/ImageView;

    int-to-float v1, v0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 1341
    :cond_6
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/ToastLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    .line 1343
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/PhotoUI;->rotateToastLayout(I)V

    .line 1346
    :cond_7
    iput v0, p0, Lcom/arcsoft/camera/PhotoUI;->mCurrentOrientation:I

    return-void
.end method

.method private rotateToastLayout(I)V
    .locals 5

    .line 1363
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ToastLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1365
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    const/4 v2, 0x0

    .line 1366
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 1367
    invoke-static {v2, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1365
    invoke-virtual {v1, v3, v4}, Lcom/arcsoft/camera/ui/ToastLayout;->measure(II)V

    .line 1368
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/ToastLayout;->getMeasuredHeight()I

    move-result v1

    .line 1369
    iget-object v3, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v3}, Lcom/arcsoft/camera/ui/ToastLayout;->getMeasuredWidth()I

    move-result v3

    .line 1374
    iget-object v4, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {v4, v1}, Lcom/arcsoft/camera/ui/ToastLayout;->setPivotX(F)V

    .line 1375
    iget-object v4, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v4, v1}, Lcom/arcsoft/camera/ui/ToastLayout;->setPivotY(F)V

    const/16 v1, 0x5a

    if-ne p1, v1, :cond_0

    .line 1379
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1380
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1381
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v1, v3

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v1, 0x18

    .line 1382
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->dpToPixel(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    .line 1386
    :cond_0
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1387
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/16 v1, 0x51

    .line 1389
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1390
    iget v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastBottom:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1393
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/ui/ToastLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1394
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ToastLayout;->setRotation(F)V

    return-void
.end method

.method private setPreviewRect()V
    .locals 5

    .line 1418
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1419
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    const v2, 0x7f0703b8

    if-ne v0, v1, :cond_0

    .line 1420
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    if-ge v0, v1, :cond_5

    .line 1421
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 1422
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    add-int/2addr v3, v2

    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 1423
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    goto/16 :goto_1

    .line 1425
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    if-le v0, v1, :cond_5

    .line 1426
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 1427
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v3, v1, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    sub-int/2addr v3, v2

    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 1428
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    goto/16 :goto_1

    .line 1431
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 1432
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 1433
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0703ba

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 1434
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    goto :goto_1

    .line 1435
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->isRatio4x3(II)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1436
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 1437
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0703bc

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 1438
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    goto :goto_1

    .line 1440
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 1441
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v3

    if-eqz v3, :cond_4

    const v3, 0x7f0703b7

    goto :goto_0

    :cond_4
    const v3, 0x7f0703b9

    :goto_0
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 1443
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 1447
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz v0, :cond_6

    .line 1448
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->onPreviewRectChanged(Landroid/graphics/Rect;)V

    :cond_6
    return-void
.end method

.method private setupSceneView(Z)V
    .locals 9

    .line 974
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_4

    .line 975
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 976
    invoke-static {}, Lcom/arcsoft/camera/app/OrientationConfig;->getOrientationDirecton()I

    move-result v1

    const v2, 0x7f07040b

    const v3, 0x7f07040e

    const v4, 0x800035

    const v5, 0x800015

    if-eq v1, v0, :cond_3

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    const/4 v6, 0x0

    const v7, 0x7f07040d

    const v8, 0x800055

    if-eq v1, v0, :cond_2

    const/4 v0, 0x2

    const v5, 0x800013

    if-eq v1, v0, :cond_1

    const/4 v0, 0x3

    if-eq v1, v0, :cond_0

    goto :goto_0

    .line 1000
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const/high16 v1, 0x43870000    # 270.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 1001
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 1002
    iput v8, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1003
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0, v7}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1004
    iput v6, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    .line 986
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const/high16 v1, 0x43340000    # 180.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 987
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 988
    iput v4, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 989
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0, v3}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 990
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    .line 993
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 994
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 995
    iput v8, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 996
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0, v7}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 997
    iput v6, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    goto :goto_0

    .line 979
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 980
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 981
    iput v4, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 982
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0, v3}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 983
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1010
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    return-void
.end method

.method private setupZoomBar(Z)V
    .locals 7

    .line 773
    sget-object v0, Lcom/arcsoft/camera/PhotoUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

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

    .line 774
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const-string v2, "setupZoomBar, leftMargin: "

    const v3, 0x7f070453

    const v4, 0x7f070454

    if-nez v1, :cond_1

    .line 775
    new-instance v1, Lcom/arcsoft/camera/ui/ZoomBar;

    iget-object v5, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v1, v5}, Lcom/arcsoft/camera/ui/ZoomBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/high16 v5, 0x3f800000    # 1.0f

    .line 776
    iget v6, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomMax:F

    invoke-virtual {v1, v5, v6}, Lcom/arcsoft/camera/ui/ZoomBar;->init(FF)V

    .line 777
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    iget v5, p0, Lcom/arcsoft/camera/PhotoUI;->mCurrentZoomRatio:F

    invoke-virtual {v1, v5}, Lcom/arcsoft/camera/ui/ZoomBar;->setCurrentValue(F)V

    .line 778
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    iget-object v5, p0, Lcom/arcsoft/camera/PhotoUI;->mOnValueChangeListener:Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;

    invoke-virtual {v1, v5}, Lcom/arcsoft/camera/ui/ZoomBar;->setOnValueChangeListener(Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;)V

    .line 779
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x10

    .line 780
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 781
    iget-object v5, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    invoke-static {v5, v3}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result p1

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 782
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

    .line 783
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 784
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/ZoomBar;->setVisibility(I)V

    goto :goto_2

    .line 786
    :cond_1
    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/ZoomBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 787
    iget-object v5, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    invoke-static {v5, v3}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result p1

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 788
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/ui/ZoomBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 789
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 793
    :goto_2
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    invoke-static {}, Lcom/arcsoft/camera/app/OrientationConfig;->getOrientationDirecton()I

    move-result p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/ui/ZoomBar;->rotateUI(IZ)V

    return-void
.end method

.method private showZoomDisableToast()V
    .locals 3

    .line 822
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 825
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 826
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    .line 829
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    if-nez v0, :cond_3

    .line 831
    new-instance v0, Lcom/arcsoft/camera/ui/ToastLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1, p0}, Lcom/arcsoft/camera/ui/ToastLayout;-><init>(Landroid/content/Context;Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    const v1, 0x7f100084

    .line 832
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/ToastLayout;->setText(I)V

    .line 833
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x51

    .line 834
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 835
    iget v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastBottom:I

    if-nez v1, :cond_2

    .line 836
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->getDefaultDisplaySize(Landroid/content/Context;)Lcom/arcsoft/camera/utils/Size;

    move-result-object v1

    .line 837
    iget v2, v1, Lcom/arcsoft/camera/utils/Size;->height:I

    iget v1, v1, Lcom/arcsoft/camera/utils/Size;->width:I

    mul-int/lit8 v1, v1, 0x4

    div-int/lit8 v1, v1, 0x3

    sub-int/2addr v2, v1

    const/16 v1, 0x18

    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->dpToPixel(I)I

    move-result v1

    add-int/2addr v2, v1

    iput v2, p0, Lcom/arcsoft/camera/PhotoUI;->toastBottom:I

    .line 839
    :cond_2
    iget v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastBottom:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 841
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 842
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    const/16 v1, 0x1388

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/ToastLayout;->showToast(I)V

    .line 844
    iget v0, p0, Lcom/arcsoft/camera/PhotoUI;->mCurrentOrientation:I

    if-eqz v0, :cond_3

    .line 845
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/PhotoUI;->rotateToastLayout(I)V

    :cond_3
    return-void
.end method


# virtual methods
.method public cancelCountDown()V
    .locals 0

    .line 370
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownView;->cancelCountDown()V

    return-void
.end method

.method public checkGalleryVisibility()V
    .locals 1

    .line 1350
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    check-cast v0, Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getMediaUriManager()Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->getUris()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 1351
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object p0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->showGalleryThumbnail(Z)V

    return-void
.end method

.method public clearFaces()V
    .locals 1

    .line 900
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz v0, :cond_0

    .line 901
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/FaceView;->clear()V

    .line 902
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/FaceView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public creatBurstCountView()V
    .locals 4

    .line 374
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    const v2, 0x7f0c001f

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 375
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    const v1, 0x7f090072

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/BurstCountView;

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    return-void
.end method

.method public createSceneView(Z)V
    .locals 4

    .line 949
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 950
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    .line 951
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 952
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 953
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 954
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const/high16 v2, -0x1000000

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v3, v3, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 955
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    const v2, 0x800015

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 957
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-ne v0, v1, :cond_2

    .line 958
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    const v2, 0x7f07040f

    invoke-static {v1, v2}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    if-eqz p1, :cond_1

    const v1, 0x800055

    .line 961
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_0

    :cond_1
    const v1, 0x800035

    .line 963
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 967
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    :cond_2
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->setupSceneView(Z)V

    return-void
.end method

.method public destoryBurstCountView()V
    .locals 2

    .line 379
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    if-eqz v0, :cond_1

    .line 380
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 381
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    .line 383
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    :cond_1
    return-void
.end method

.method public destorySceneView()V
    .locals 2

    .line 1024
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1025
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1026
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    .line 1028
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    :cond_1
    return-void
.end method

.method public enableZoom(Z)V
    .locals 0

    .line 1065
    iput-boolean p1, p0, Lcom/arcsoft/camera/PhotoUI;->mEnableZoom:Z

    return-void
.end method

.method public getBurstCountView()Lcom/arcsoft/camera/ui/BurstCountView;
    .locals 0

    .line 392
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    return-object p0
.end method

.method public getCaptureProgressBar()Landroid/widget/ProgressBar;
    .locals 0

    .line 1452
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mCaptureProgressBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public getFocusUI()Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;
    .locals 0

    .line 496
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFocusUI:Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    return-object p0
.end method

.method public getGestureListener()Landroid/view/GestureDetector$OnGestureListener;
    .locals 0

    .line 262
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewGestureListener:Landroid/view/GestureDetector$OnGestureListener;

    return-object p0
.end method

.method public getPreviewRect()Landroid/graphics/Rect;
    .locals 0

    .line 1414
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method public getRootView()Landroid/view/View;
    .locals 0

    .line 541
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public getTouchListener()Landroid/view/View$OnTouchListener;
    .locals 0

    .line 267
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewOnTouchListener:Landroid/view/View$OnTouchListener;

    return-object p0
.end method

.method public hasFace()Z
    .locals 0

    .line 896
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->existFace()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public hideOrShowFaceView(Z)V
    .locals 1

    .line 483
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 485
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/FaceView;->clear()V

    .line 488
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/FaceView;->setBlockDraw(Z)V

    :cond_1
    return-void
.end method

.method public hidePostCaptureAlert()V
    .locals 2

    .line 714
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewDecodeTask:Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 715
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->cancel(Z)Z

    .line 717
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz p0, :cond_1

    .line 718
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->resume()V

    :cond_1
    return-void
.end method

.method public hideProgressDialog()V
    .locals 0

    .line 1059
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz p0, :cond_0

    .line 1060
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public hideReview()V
    .locals 2

    .line 468
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    .line 469
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideAutoView:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 470
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hideSceneView()V
    .locals 1

    .line 1040
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    .line 1041
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hideSecondLevelIndicator()V
    .locals 0

    .line 668
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz p0, :cond_0

    .line 669
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->hideSecondLevelIndicator()V

    :cond_0
    return-void
.end method

.method public initExposure()V
    .locals 0

    .line 570
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->initExposure()V

    return-void
.end method

.method public initIndicators(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 7

    .line 574
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-nez v0, :cond_0

    .line 575
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v4, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    move-object v1, v0

    move-object v5, p0

    invoke-direct/range {v1 .. v6}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;-><init>(Landroid/content/Context;Lcom/arcsoft/camera/app/AppController;Landroid/widget/FrameLayout;Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    .line 577
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->init(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    return-void
.end method

.method public initSecondTime(Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera2/portability/CameraSettings;)V
    .locals 0

    .line 678
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/PhotoUI;->initZoom(Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera2/portability/CameraSettings;)V

    .line 679
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {p1}, Lcom/arcsoft/camera/PhotoController;->isImageCaptureIntent()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 680
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->hidePostCaptureAlert()V

    :cond_0
    return-void
.end method

.method public initZoom(Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera2/portability/CameraSettings;)V
    .locals 4

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 685
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 689
    :cond_0
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxZoomRatioFunc()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomMax:F

    .line 690
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentZoomRatio()F

    move-result v1

    new-instance v2, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;-><init>(Lcom/arcsoft/camera/PhotoUI;Lcom/arcsoft/camera/PhotoUI$1;)V

    invoke-virtual {v0, p1, v1, v2}, Lcom/arcsoft/camera/ui/PreviewOverlay;->setupZoom(FFLcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;)V

    .line 691
    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentZoomRatio()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/PhotoUI;->mCurrentZoomRatio:F

    return-void

    .line 686
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->resetZoom()V

    return-void
.end method

.method public isAutoViewShown()Z
    .locals 1

    .line 475
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 476
    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public isCountingDown()Z
    .locals 0

    .line 340
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownView;->isCountingDown()Z

    move-result p0

    return p0
.end method

.method public isEnableZoom()Z
    .locals 0

    .line 1069
    iget-boolean p0, p0, Lcom/arcsoft/camera/PhotoUI;->mEnableZoom:Z

    return p0
.end method

.method public isIndicatorSecondLevel()Z
    .locals 0

    .line 661
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz p0, :cond_0

    .line 662
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->isIndicatorSecondLevel()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onBackPressed()Z
    .locals 2

    .line 695
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {v0}, Lcom/arcsoft/camera/PhotoController;->isImageCaptureIntent()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 696
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/PhotoController;->onIntentCaptureCancelled()V

    return v1

    .line 700
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/PhotoController;->isCameraIdle()Z

    move-result p0

    xor-int/2addr p0, v1

    return p0
.end method

.method public onBatteryChanged(I)V
    .locals 3

    .line 1187
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0xf

    if-le p1, v2, :cond_1

    const/4 p0, 0x0

    .line 1193
    invoke-virtual {v0, p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showBatteryView(ZI)V

    return-void

    :cond_1
    if-gt p1, v2, :cond_2

    const/4 v2, 0x5

    if-le p1, v2, :cond_2

    const/4 v1, 0x1

    .line 1198
    invoke-virtual {v0, v1, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showBatteryView(ZI)V

    .line 1199
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    goto :goto_0

    :cond_2
    const/16 p0, 0xc

    .line 1203
    invoke-virtual {v1, p0}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onCameraOpened(Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera2/portability/CameraSettings;)V
    .locals 0

    .line 674
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/PhotoUI;->initZoom(Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera2/portability/CameraSettings;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1175
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->onGallerySelected()V

    return-void
.end method

.method public onGPSViewChanged(I)V
    .locals 0

    .line 1400
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsView:Landroid/widget/ImageView;

    const p1, 0x7f0800a7

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method public onIndicateItemClick()V
    .locals 2

    .line 1141
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->isAutoViewShown()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1142
    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/PhotoUI;->updateIntentReview(ZLandroid/graphics/Bitmap;)V

    .line 1145
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1146
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    :cond_1
    return-void
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 1

    .line 1073
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    if-eqz v0, :cond_0

    .line 1074
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->onLayoutOrientationChanged(Z)V

    .line 1076
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    if-eqz v0, :cond_1

    .line 1077
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->setupZoomBar(Z)V

    .line 1079
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz v0, :cond_2

    .line 1080
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->onLayoutOrientationChanged(Z)V

    .line 1083
    :cond_2
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->setupSceneView(Z)V

    return-void
.end method

.method public onMemoryInsufficient(JZ)V
    .locals 2

    .line 1210
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1215
    :cond_0
    new-instance v1, Lcom/arcsoft/camera/PhotoUI$8;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/arcsoft/camera/PhotoUI$8;-><init>(Lcom/arcsoft/camera/PhotoUI;JZ)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 879
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz v0, :cond_0

    .line 880
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/FaceView;->clear()V

    .line 883
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 884
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 885
    iput-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewBitmap:Landroid/graphics/Bitmap;

    :cond_1
    const/4 v0, 0x0

    .line 888
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/PhotoUI;->updateIntentReview(ZLandroid/graphics/Bitmap;)V

    .line 890
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->releaseIndicators()V

    const/4 v0, 0x0

    .line 892
    iput v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAspectRatio:F

    return-void
.end method

.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 5

    .line 310
    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewWidth:I

    .line 311
    iget v0, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewHeight:I

    .line 313
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/Rect;->top:I

    iget v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewWidth:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->bottom:I

    .line 314
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewHeight:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/graphics/Rect;->right:I

    .line 316
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->setPreviewRect()V

    .line 317
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz p1, :cond_0

    .line 318
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/FaceView;->onPreviewAreaChanged(Landroid/graphics/RectF;)V

    .line 321
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mCaptureProgressBar:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_1

    .line 322
    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 323
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 324
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mCaptureProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    int-to-float p0, p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/CountDownView;->onPreviewAreaChanged(Landroid/graphics/RectF;)V

    return-void
.end method

.method public onPreviewFlipped()V
    .locals 0

    .line 305
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/PhotoController;->updateCameraOrientation()V

    return-void
.end method

.method public onPreviewLayoutChanged(Landroid/view/View;IIIIIIII)V
    .locals 1

    sub-int p1, p4, p2

    sub-int v0, p5, p3

    sub-int/2addr p8, p6

    sub-int/2addr p9, p7

    if-ne p1, p8, :cond_0

    if-eq v0, p9, :cond_1

    .line 294
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 295
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iput p3, p1, Landroid/graphics/Rect;->top:I

    .line 296
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iput p4, p1, Landroid/graphics/Rect;->right:I

    .line 297
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mPreviewRect:Landroid/graphics/Rect;

    iput p5, p1, Landroid/graphics/Rect;->bottom:I

    .line 299
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->setPreviewRect()V

    :cond_1
    return-void
.end method

.method public onPreviewSizeChanged(II)V
    .locals 0

    .line 1087
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz p0, :cond_0

    .line 1088
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/ui/FaceView;->onPreviewSizeChanged(II)V

    :cond_0
    return-void
.end method

.method public onStartFaceDetection(IZ)V
    .locals 2

    .line 907
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz v0, :cond_0

    .line 908
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/FaceView;->clear()V

    .line 909
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/FaceView;->setVisibility(I)V

    .line 910
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/FaceView;->setDisplayOrientation(I)V

    .line 911
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/ui/FaceView;->setMirror(Z)V

    .line 912
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->resume()V

    :cond_0
    return-void
.end method

.method public onStopFaceDetection()V
    .locals 2

    .line 917
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableSetFaceResult:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 919
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->revealFocusUI()V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 518
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/PhotoController;->onPreviewUIReady()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 528
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {p0}, Lcom/arcsoft/camera/PhotoController;->onPreviewUIDestroyed()V

    const/4 p0, 0x1

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 1

    .line 534
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableForNextFrame:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 535
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x0

    .line 536
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableForNextFrame:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method public onSwicthButtonClick()V
    .locals 2

    .line 1152
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1153
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    .line 1156
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->releaseZoomToast()V

    return-void
.end method

.method public onThermalChanged(I)V
    .locals 1

    const/16 v0, 0x258

    if-eq p1, v0, :cond_3

    const/16 v0, 0x25c

    if-eq p1, v0, :cond_2

    const/16 v0, 0x262

    if-eq p1, v0, :cond_2

    const/16 v0, 0x26c

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1292
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->thermalView:Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 1293
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1294
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    const/16 p1, 0x9

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    goto :goto_0

    .line 1288
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    goto :goto_0

    .line 1298
    :cond_3
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->thermalView:Landroid/widget/ImageView;

    if-eqz p0, :cond_4

    const/4 p1, 0x4

    .line 1299
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onThumbnailError()V
    .locals 1

    const/16 v0, 0x13

    .line 1405
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/PhotoUI;->showDialog(I)V

    return-void
.end method

.method public onToastClose()V
    .locals 2

    .line 1357
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 1358
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    return-void
.end method

.method public releaseHandler()V
    .locals 1

    .line 618
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public releaseIndicators()V
    .locals 1

    .line 611
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz v0, :cond_0

    .line 612
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->release()V

    const/4 v0, 0x0

    .line 613
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    :cond_0
    return-void
.end method

.method public releaseZoomToast()V
    .locals 2

    .line 646
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ToastLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 647
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ToastLayout;->release()V

    .line 648
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 649
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    :cond_0
    return-void
.end method

.method public rotateUI(I)V
    .locals 3

    .line 1093
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1094
    invoke-virtual {v0, p1, v1}, Lcom/arcsoft/camera/ui/ZoomBar;->rotateUI(IZ)V

    .line 1096
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz v0, :cond_1

    .line 1097
    invoke-virtual {v0, p1, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->rotateUI(IZ)V

    .line 1099
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

    if-eqz v0, :cond_2

    .line 1100
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->rotateUI(I)V

    .line 1102
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    if-eqz v0, :cond_3

    .line 1103
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->rotateUI(I)V

    .line 1105
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    if-eqz v0, :cond_4

    .line 1106
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->rotateUI(I)V

    .line 1108
    :cond_4
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->rotateGPSUI(I)V

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-eq p1, v1, :cond_6

    const/4 v2, 0x2

    if-eq p1, v2, :cond_5

    const/4 v2, 0x3

    if-eq p1, v2, :cond_6

    :cond_5
    move v1, v0

    .line 1134
    :cond_6
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    if-eqz p1, :cond_7

    .line 1135
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/PhotoUI;->setupSceneView(Z)V

    :cond_7
    return-void
.end method

.method public setAutoReviewEnabled(Z)V
    .locals 0

    .line 1179
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewImage:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    .line 1180
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public setBurstCountViewVisibility(Z)V
    .locals 0

    .line 388
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mBurstCountView:Lcom/arcsoft/camera/ui/BurstCountView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->setVisibility(I)V

    return-void
.end method

.method public setCountdownFinishedListener(Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;)V
    .locals 0

    .line 363
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->setCountDownStatusListener(Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;)V

    return-void
.end method

.method public setDisplayOrientation(I)V
    .locals 0

    .line 722
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz p0, :cond_0

    .line 723
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/FaceView;->setDisplayOrientation(I)V

    :cond_0
    return-void
.end method

.method public setFaceResult(Lcom/arcsoft/camera/engine/def/MFaceResult;)V
    .locals 2

    .line 923
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableSetFaceResult:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 924
    new-instance v0, Lcom/arcsoft/camera/PhotoUI$6;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera/PhotoUI$6;-><init>(Lcom/arcsoft/camera/PhotoUI;Lcom/arcsoft/camera/engine/def/MFaceResult;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableSetFaceResult:Ljava/lang/Runnable;

    .line 945
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setProcessBarVisibility(I)V
    .locals 0

    .line 1456
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mCaptureProgressBar:Landroid/widget/ProgressBar;

    if-eqz p0, :cond_0

    .line 1457
    invoke-virtual {p0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setRunnableForNextFrame(Ljava/lang/Runnable;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableForNextFrame:Ljava/lang/Runnable;

    return-void
.end method

.method public setShowZoomUIWhileZoom(Z)V
    .locals 0

    .line 728
    iput-boolean p1, p0, Lcom/arcsoft/camera/PhotoUI;->mShowZoomUI:Z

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

.method public showDialog(I)V
    .locals 0

    .line 1409
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->dialogManager:Lcom/arcsoft/camera/ui/DialogManager;

    if-eqz p0, :cond_0

    .line 1410
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    :cond_0
    return-void
.end method

.method public showFirstIndicators(Z)V
    .locals 1

    .line 654
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz v0, :cond_0

    .line 655
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showFirstLevelIndicator(Z)V

    .line 657
    :cond_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->showWaringIndicators(Z)V

    return-void
.end method

.method public showImage4Review([BIZ)V
    .locals 1

    .line 705
    new-instance v0, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;-><init>(Lcom/arcsoft/camera/PhotoUI;[BIZ)V

    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mIntentReviewDecodeTask:Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 706
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 709
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mFaceView:Lcom/arcsoft/camera/ui/FaceView;

    if-eqz p0, :cond_0

    .line 710
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->pause()V

    :cond_0
    return-void
.end method

.method public showIndicator(IZ)V
    .locals 0

    .line 557
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x2

    if-eq p1, p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 562
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showBeautyIndicator(Z)V

    :goto_0
    return-void
.end method

.method public showIndicatorForStates(IZ)V
    .locals 1

    .line 545
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 550
    :cond_1
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showBeautyIndicator(Z)V

    :goto_0
    return-void
.end method

.method public showProgressDialog()V
    .locals 0

    .line 1053
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mProgressDialog:Landroid/app/ProgressDialog;

    if-eqz p0, :cond_0

    .line 1054
    invoke-virtual {p0}, Landroid/app/ProgressDialog;->show()V

    :cond_0
    return-void
.end method

.method public showSceneView()V
    .locals 1

    .line 1033
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 1035
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public showSecondIndicators(Z)V
    .locals 0

    .line 622
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorView:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    if-eqz p0, :cond_0

    .line 623
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSecondLevelIndicator(Z)V

    :cond_0
    return-void
.end method

.method public showWaringIndicators(Z)V
    .locals 2

    if-nez p1, :cond_1

    .line 629
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsTemperLayout:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    .line 630
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 633
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->releaseZoomToast()V

    goto :goto_0

    .line 635
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->gpsTemperLayout:Landroid/view/View;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 636
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 640
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mIndicatorWarningLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    if-eqz p0, :cond_3

    .line 641
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showView(Z)V

    :cond_3
    return-void
.end method

.method public showZoomBar(Z)V
    .locals 2

    .line 851
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    if-eqz v0, :cond_1

    .line 852
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideZoomBar:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz p1, :cond_0

    .line 854
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->setVisibility(I)V

    goto :goto_0

    .line 856
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public startCountdown(I)V
    .locals 2

    .line 350
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ToastLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 351
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ToastLayout;->release()V

    .line 352
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mRootView:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 353
    iput-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->toastLayout:Lcom/arcsoft/camera/ui/ToastLayout;

    .line 356
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mCountdownView:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->startCountDown(I)V

    return-void
.end method

.method public updateIntentReview(ZLandroid/graphics/Bitmap;)V
    .locals 1

    .line 448
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewImage:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 449
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 450
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 451
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 453
    :cond_0
    iput-object p2, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoViewBmp:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    .line 456
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 457
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->hideAutoViewDelay()V

    .line 458
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Landroid/widget/RelativeLayout;->bringToFront()V

    goto :goto_0

    .line 460
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI;->mHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/arcsoft/camera/PhotoUI;->mRunnableHideAutoView:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 461
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mAutoReviewLayout:Landroid/widget/RelativeLayout;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public updatePreviewAspectRatio(F)V
    .locals 4

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    .line 502
    sget-object p0, Lcom/arcsoft/camera/PhotoUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid aspect ratio: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    div-float p1, v0, p1

    .line 509
    :cond_1
    iget v0, p0, Lcom/arcsoft/camera/PhotoUI;->mAspectRatio:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpl-double v0, v0, v2

    if-lez v0, :cond_2

    .line 510
    iput p1, p0, Lcom/arcsoft/camera/PhotoUI;->mAspectRatio:F

    .line 512
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mPhotoController:Lcom/arcsoft/camera/PhotoController;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/PhotoController;->updatePreviewAspectRatio(F)V

    :cond_2
    return-void
.end method

.method public updateSceneView(I)V
    .locals 0

    .line 1047
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mSceneView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 1048
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    return-void
.end method

.method public updateZoomBar(F)V
    .locals 0

    .line 797
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    if-eqz p0, :cond_0

    .line 798
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ZoomBar;->setCurrentValue(F)V

    :cond_0
    return-void
.end method

.method public zoomOnce(Z)V
    .locals 3

    .line 803
    iget-boolean v0, p0, Lcom/arcsoft/camera/PhotoUI;->mEnableZoom:Z

    if-nez v0, :cond_0

    .line 804
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->showZoomDisableToast()V

    return-void

    .line 808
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

    .line 809
    :goto_0
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/PhotoUI;->setupZoomBar(Z)V

    .line 810
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/PhotoUI;->showZoomBar(Z)V

    .line 811
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI;->mZoomBar:Lcom/arcsoft/camera/ui/ZoomBar;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_2

    .line 813
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ZoomBar;->zoomInOnce()V

    goto :goto_1

    .line 815
    :cond_2
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/ZoomBar;->zoomOutOnce()V

    .line 818
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/arcsoft/camera/PhotoUI;->hideZoomBarDelay()V

    return-void
.end method
