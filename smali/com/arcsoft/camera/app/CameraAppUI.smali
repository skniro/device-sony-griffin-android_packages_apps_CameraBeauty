.class public Lcom/arcsoft/camera/app/CameraAppUI;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/arcsoft/camera/ShutterButtonCallback$OnShutterButtonListener;
.implements Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/app/CameraAppUI$MyGestureListener;,
        Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;,
        Lcom/arcsoft/camera/app/CameraAppUI$AnimationFinishedListener;,
        Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;,
        Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;
    }
.end annotation


# static fields
.field private static final COVER_STATE_HIDDEN:I = 0x0

.field private static final COVER_STATE_SHOWN:I = 0x1

.field private static final COVER_STATE_WILL_HIDE_AT_NEXT_FRAME:I = 0x2

.field private static final COVER_STATE_WILL_HIDE_AT_NEXT_TEXTURE_UPDATE:I = 0x3

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private glRunnable:Ljava/lang/Runnable;

.field private final mActivity:Landroid/app/Activity;

.field private final mAppController:Lcom/arcsoft/camera/app/AppController;

.field private final mAppRootLayout:Lcom/arcsoft/camera/ui/MainActivityLayout;

.field private mBenchmarkTextView:Landroid/widget/TextView;

.field private mCameraCustomImageView:Landroid/widget/ImageView;

.field private mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

.field private mCameraGaussBlurView:Landroid/widget/ImageView;

.field private mCameraGridLines:Lcom/arcsoft/camera/ui/GridLines;

.field private mCameraLastRotation:I

.field private mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

.field private final mCameraPreviewLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

.field private mCameraPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

.field private mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

.field private final mCameraRootLayout:Landroid/widget/FrameLayout;

.field private mCaptureFeedback:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedback;

.field private final mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

.field private mCloseAnim:Z

.field private mCurRadius:F

.field private mCurrentOrientation:I

.field private mCustomTextView:Landroid/widget/TextView;

.field private mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private mDisplayOrientation:I

.field private mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

.field private final mGestureDetector:Landroid/view/GestureDetector;

.field private final mIsCaptureIntent:Z

.field private mIsLandscape:Z

.field private final mLock:[B

.field private final mMainHandler:Landroid/os/Handler;

.field private mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

.field private mModeCoverState:I

.field private mModuleUILayout:Landroid/widget/FrameLayout;

.field private mPreviewFrameLayout:Landroid/widget/FrameLayout;

.field private final mRadiusEnd:F

.field private mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

.field private mScaleAnimator:Landroid/view/ViewPropertyAnimator;

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mTextureHeight:I

.field private mTextureView:Landroid/view/TextureView;

.field private mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

.field private mTextureWidth:I

.field private mTimeConsumingView:Landroid/widget/TextView;

.field private mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

.field private mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

.field private mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

.field private mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

.field protected mbForceFlashEnable:Z

.field private mbGaussBlurViewEnable:Z

.field private mbGlSurfaceViewEnable:Z

.field private mbPaused:Z

.field private originalOirentation:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 76
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CameraAppUI"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;Lcom/arcsoft/camera/ui/MainActivityLayout;ZLandroid/os/Handler;)V
    .locals 5

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 95
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mPreviewFrameLayout:Landroid/widget/FrameLayout;

    .line 96
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    .line 97
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    .line 98
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    .line 99
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    .line 100
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGaussBlurView:Landroid/widget/ImageView;

    .line 101
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    .line 102
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 104
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    .line 120
    iput v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModeCoverState:I

    .line 123
    new-instance v2, Lcom/arcsoft/camera/app/CameraAppUI$1;

    invoke-direct {v2, p0}, Lcom/arcsoft/camera/app/CameraAppUI$1;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    iput-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    const/4 v2, 0x1

    .line 134
    iput-boolean v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbForceFlashEnable:Z

    .line 135
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGlSurfaceViewEnable:Z

    .line 137
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGaussBlurViewEnable:Z

    new-array v3, v1, [B

    .line 138
    iput-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mLock:[B

    const/high16 v3, 0x40c00000    # 6.0f

    .line 141
    iput v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mRadiusEnd:F

    .line 148
    iput v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    .line 149
    iput v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->originalOirentation:I

    .line 150
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbPaused:Z

    .line 151
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCloseAnim:Z

    .line 357
    new-instance v3, Lcom/arcsoft/camera/app/CameraAppUI$2;

    invoke-direct {v3, p0}, Lcom/arcsoft/camera/app/CameraAppUI$2;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    iput-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->glRunnable:Ljava/lang/Runnable;

    .line 168
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 169
    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v3

    iput-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    .line 170
    iput-boolean p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsCaptureIntent:Z

    .line 171
    iput-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMainHandler:Landroid/os/Handler;

    .line 173
    iput-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppRootLayout:Lcom/arcsoft/camera/ui/MainActivityLayout;

    const p3, 0x7f090076

    .line 174
    invoke-virtual {p2, p3}, Lcom/arcsoft/camera/ui/MainActivityLayout;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    const p4, 0x7f090182

    .line 175
    invoke-virtual {p3, p4}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/FrameLayout;

    iput-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mPreviewFrameLayout:Landroid/widget/FrameLayout;

    .line 178
    new-instance p4, Landroid/widget/ImageView;

    invoke-direct {p4, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    const v4, 0x7f080190

    .line 179
    invoke-virtual {p4, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 180
    iget-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    invoke-virtual {p3, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 181
    iget-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    const/16 v4, 0x8

    invoke-virtual {p4, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 182
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->updateCustomViewPosition(Z)V

    .line 185
    new-instance p4, Landroid/widget/TextView;

    invoke-direct {p4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    .line 186
    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 187
    iget-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 188
    iget-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 189
    iget-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {p4, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 190
    iget-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    invoke-virtual {p3, p4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 191
    iget-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    invoke-virtual {p4, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 192
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->updateCustomTextViewPosition(Z)V

    .line 194
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->initializeTextureView()V

    .line 195
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->initializeGLSurfaceView()V

    .line 196
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->iniGaussBlurView()V

    .line 198
    new-instance p4, Landroid/view/GestureDetector;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getAndroidContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$MyGestureListener;

    invoke-direct {v1, p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI$MyGestureListener;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;Lcom/arcsoft/camera/app/CameraAppUI$1;)V

    invoke-direct {p4, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p4, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mGestureDetector:Landroid/view/GestureDetector;

    .line 200
    new-instance p1, Lcom/arcsoft/camera/CaptureLayoutHelper;

    invoke-direct {p1}, Lcom/arcsoft/camera/CaptureLayoutHelper;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    .line 202
    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/ui/MainActivityLayout;->setNonDecorWindowSizeChangedListener(Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;)V

    .line 203
    invoke-direct {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->initDisplayListener()V

    .line 205
    new-instance p1, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-direct {p1, v3}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;-><init>(Landroid/content/Context;)V

    .line 206
    invoke-virtual {p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 207
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    const/4 p3, -0x1

    iput p3, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 208
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iput p3, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 p2, 0x4

    .line 209
    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->setVisibility(I)V

    .line 210
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCaptureFeedback:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedback;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/PreviewStatusListener;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/BottomBar;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera/app/CameraAppUI;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGlSurfaceViewEnable:Z

    return p0
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera/app/CameraAppUI;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGaussBlurViewEnable:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/widget/ImageView;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGaussBlurView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/SettingListViewLayout;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/widget/FrameLayout;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/module/PageStateChangeListener;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/arcsoft/camera/app/CameraAppUI;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCloseAnim:Z

    return p1
.end method

.method static synthetic access$1800(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/SettingListViewLayout;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/SettingListViewLayout;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/view/GestureDetector;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mGestureDetector:Landroid/view/GestureDetector;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/SettingListViewLayout;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/app/AppController;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    return-object p0
.end method

.method static synthetic access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 69
    sget-object v0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/app/CameraAppUI;)I
    .locals 0

    .line 69
    iget p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraLastRotation:I

    return p0
.end method

.method static synthetic access$502(Lcom/arcsoft/camera/app/CameraAppUI;I)I
    .locals 0

    .line 69
    iput p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraLastRotation:I

    return p1
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    return-object p0
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/view/TextureView;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$802(Lcom/arcsoft/camera/app/CameraAppUI;Z)Z
    .locals 0

    .line 69
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbPaused:Z

    return p1
.end method

.method private initDisplayListener()V
    .locals 2

    .line 298
    sget-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_DISPLAY_LISTENER:Z

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getAndroidContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraLastRotation:I

    .line 321
    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 322
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getAndroidContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "display"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    :cond_0
    return-void
.end method

.method private onPreviewListenerChanged()V
    .locals 2

    .line 375
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    invoke-interface {v0}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->getGestureListener()Landroid/view/GestureDetector$OnGestureListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 377
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->setGestureListener(Landroid/view/GestureDetector$OnGestureListener;)V

    .line 379
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    invoke-interface {v0}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->getTouchListener()Landroid/view/View$OnTouchListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 381
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->setTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 384
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->shouldAutoAdjustTransformMatrixOnLayout()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/TextureViewHelper;->setAutoAdjustTransform(Z)V

    return-void
.end method


# virtual methods
.method public TimeConsumingView()V
    .locals 2

    .line 707
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 708
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x33

    .line 709
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v1, 0x120

    .line 710
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 711
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public addPreviewAreaChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
    .locals 0

    .line 394
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->addPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    return-void
.end method

.method public applyModuleSpecs(Lcom/arcsoft/camera/hardware/HardwareSpec;Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;)V
    .locals 1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 966
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    iget-object v0, p2, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;->topBarCallback:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/TopBar;->setTopBarListener(Landroid/view/View$OnClickListener;)V

    .line 968
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/TopBar;->refreshTimer()V

    .line 969
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/TopBar;->refreshMirrorBtn()V

    .line 970
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/TopBar;->refreshTouchCaptureBtn()V

    .line 971
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/TopBar;->refreshResolutionBtn()V

    .line 972
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/TopBar;->setVisibility(I)V

    .line 974
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    iget-object v0, p2, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;->bottomBarTouchCallback:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/BottomBar;->setBottomBarTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 975
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    iget-object p2, p2, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;->bottomBarClickCallback:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/ui/BottomBar;->setBottomBarClickListener(Landroid/view/View$OnClickListener;)V

    .line 977
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/BottomBar;->switchToCapture()V

    .line 978
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshShutterBtn()V

    :cond_1
    :goto_0
    return-void
.end method

.method public beforeRecording()V
    .locals 2

    .line 1426
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz v0, :cond_0

    .line 1427
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/BottomBar;->onPreRecording()V

    .line 1428
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    const/4 v1, 0x0

    iget-boolean p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsCaptureIntent:Z

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera/ui/BottomBar;->switchToCaptureParams(IZ)V

    :cond_0
    return-void
.end method

.method public blackPreviewWhenResolutionChange()V
    .locals 3

    .line 1489
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->drawGlSurfaceviewBlackScreen()V

    .line 1490
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->glRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public clearFocusUI()V
    .locals 1

    .line 989
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

    if-eqz v0, :cond_0

    .line 990
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/FocusOverlay;->clearFocus()V

    .line 991
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/FocusOverlay;->enableFocusUI(Z)V

    :cond_0
    return-void
.end method

.method public clearModuleUI()V
    .locals 1

    .line 716
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModuleUILayout:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    .line 717
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    :cond_0
    const/4 v0, 0x1

    .line 720
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->setShutterButtonEnabled(Z)V

    const/4 v0, 0x0

    .line 721
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    .line 722
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->reset()V

    .line 723
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/FocusOverlay;->setVisibility(I)V

    return-void
.end method

.method public clearPreviewTransform()V
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {p0}, Lcom/arcsoft/camera/TextureViewHelper;->clearTransform()V

    return-void
.end method

.method public closeMirrorListView(Z)V
    .locals 1

    .line 1298
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    .line 1300
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->unint()V

    .line 1301
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1302
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageClosed()V

    return-void

    .line 1307
    :cond_0
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_1

    .line 1308
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010037

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1310
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010038

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1312
    :goto_0
    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$12;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$12;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 1333
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_2
    return-void
.end method

.method public closePage(Z)V
    .locals 1

    .line 1405
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isTimerListViewOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1406
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeTimerListView(Z)V

    goto :goto_0

    .line 1407
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isResolutonListViewOpen()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1408
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeResolutionListView(Z)V

    goto :goto_0

    .line 1409
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isMirrorListViewOpen()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1410
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeMirrorListView(Z)V

    goto :goto_0

    .line 1411
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isTouchCaptureListViewOpen()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1412
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closeTouchCaptureListView(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method public closeResolutionListView(Z)V
    .locals 1

    .line 1258
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    .line 1260
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->unint()V

    .line 1261
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1262
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageClosed()V

    return-void

    .line 1267
    :cond_0
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_1

    .line 1268
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010037

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1270
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010038

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1272
    :goto_0
    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$11;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$11;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 1293
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_2
    return-void
.end method

.method public closeTimerListView(Z)V
    .locals 1

    .line 1150
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    .line 1153
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->unint()V

    .line 1154
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1155
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageClosed()V

    return-void

    .line 1159
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCloseAnim:Z

    if-eqz v0, :cond_1

    return-void

    .line 1160
    :cond_1
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCloseAnim:Z

    .line 1162
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_2

    .line 1163
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010037

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1165
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010038

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1167
    :goto_0
    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$10;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$10;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 1189
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_3
    return-void
.end method

.method public closeTouchCaptureListView(Z)V
    .locals 1

    .line 1338
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    .line 1340
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->unint()V

    .line 1341
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1342
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p0}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageClosed()V

    return-void

    .line 1347
    :cond_0
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_1

    .line 1348
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010037

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1350
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const v0, 0x7f010038

    invoke-static {p1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1352
    :goto_0
    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$13;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$13;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 1373
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_2
    return-void
.end method

.method public drawGlSurfaceviewBlackScreen()V
    .locals 1

    .line 1052
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    if-nez v0, :cond_0

    return-void

    .line 1054
    :cond_0
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGlSurfaceViewEnable:Z

    if-eqz p0, :cond_1

    if-eqz v0, :cond_1

    .line 1055
    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->drawBlackScreen()V

    :cond_1
    return-void
.end method

.method public drawGlSurfaceviewPreviewFrame([Ljava/nio/ByteBuffer;III)V
    .locals 1

    .line 1060
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbPaused:Z

    if-eqz v0, :cond_0

    .line 1061
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->drawGlSurfaceviewBlackScreen()V

    goto :goto_0

    .line 1063
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGlSurfaceViewEnable:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    if-eqz p0, :cond_1

    .line 1064
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->drawPreviewFrame([Ljava/nio/ByteBuffer;III)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public enableFocusUI(Z)V
    .locals 0

    .line 983
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

    if-eqz p0, :cond_0

    .line 984
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/FocusOverlay;->enableFocusUI(Z)V

    :cond_0
    return-void
.end method

.method public enableGaussBlurView(Z)V
    .locals 3

    .line 1070
    sget-object v0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableGaussBlurView enable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1071
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGaussBlurViewEnable:Z

    if-nez p1, :cond_0

    .line 1073
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGaussBlurView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->bringToFront()V

    .line 1074
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$8;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$8;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1083
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$9;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$9;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public enableGlSurfaceView(Z)V
    .locals 1

    .line 1000
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGlSurfaceViewEnable:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 1003
    :cond_0
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGlSurfaceViewEnable:Z

    if-nez p1, :cond_1

    .line 1005
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {p1}, Landroid/view/TextureView;->bringToFront()V

    .line 1006
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$7;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI$7;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {p1, v0}, Landroid/view/TextureView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public freezeScreenUntilPreviewReady()V
    .locals 2

    .line 273
    sget-object v0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "freezeScreenUntilPreviewReady"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 274
    iput v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModeCoverState:I

    return-void
.end method

.method public getBenchmarkView()Landroid/widget/TextView;
    .locals 0

    .line 677
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;
    .locals 0

    .line 912
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    return-object p0
.end method

.method public getCustomImageView()Landroid/widget/ImageView;
    .locals 0

    .line 524
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getCustomTextView()Landroid/widget/TextView;
    .locals 0

    .line 528
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getFullscreenRect()Landroid/graphics/RectF;
    .locals 0

    .line 238
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {p0}, Lcom/arcsoft/camera/TextureViewHelper;->getFullscreenRect()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getModuleRootView()Landroid/widget/FrameLayout;
    .locals 0

    .line 520
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method public getPreviewTransform(Landroid/graphics/Matrix;)Landroid/graphics/Matrix;
    .locals 0

    .line 345
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {p0, p1}, Landroid/view/TextureView;->getTransform(Landroid/graphics/Matrix;)Landroid/graphics/Matrix;

    move-result-object p0

    return-object p0
.end method

.method public getSurfaceHeight()I
    .locals 0

    .line 768
    iget p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureHeight:I

    return p0
.end method

.method public getSurfaceTexture()Landroid/graphics/SurfaceTexture;
    .locals 0

    .line 758
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method public getSurfaceWidth()I
    .locals 0

    .line 763
    iget p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureWidth:I

    return p0
.end method

.method public getTimeConsumingView()Landroid/widget/TextView;
    .locals 0

    .line 681
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getTopBar()Lcom/arcsoft/camera/ui/TopBar;
    .locals 0

    .line 908
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    return-object p0
.end method

.method public hideBottomBar()V
    .locals 1

    .line 836
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->setVisibility(I)V

    return-void
.end method

.method public hideBottomBarExceptShutterBtn()V
    .locals 1

    .line 840
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->showBottomBarExceptShutterBtn(I)V

    return-void
.end method

.method public hideGridLines()V
    .locals 1

    .line 820
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGridLines:Lcom/arcsoft/camera/ui/GridLines;

    if-eqz p0, :cond_0

    const/4 v0, 0x4

    .line 821
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/GridLines;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hideShutterBtn()V
    .locals 0

    .line 848
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->hideShutterBtn()V

    return-void
.end method

.method public hideTopBar()V
    .locals 1

    .line 858
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/TopBar;->setVisibility(I)V

    return-void
.end method

.method public iniGaussBlurView()V
    .locals 3

    .line 441
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGaussBlurView:Landroid/widget/ImageView;

    .line 443
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 444
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGaussBlurView:Landroid/widget/ImageView;

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 445
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mPreviewFrameLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGaussBlurView:Landroid/widget/ImageView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGaussBlurView:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public initializeGLSurfaceView()V
    .locals 5

    .line 415
    new-instance v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    const/4 v1, 0x1

    .line 416
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setDataFormat(Z)V

    .line 417
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    if-nez v0, :cond_0

    return-void

    .line 421
    :cond_0
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setRenderListener(Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;)V

    .line 422
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setZOrderMediaOverlay(Z)V

    .line 423
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, 0x7f0703b7

    goto :goto_0

    :cond_1
    const v2, 0x7f0703b9

    :goto_0
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 425
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    .line 426
    iget v3, v2, Lcom/arcsoft/camera/utils/Size;->width:I

    iget v4, v2, Lcom/arcsoft/camera/utils/Size;->height:I

    if-le v3, v4, :cond_2

    iget v2, v2, Lcom/arcsoft/camera/utils/Size;->width:I

    goto :goto_1

    :cond_2
    iget v2, v2, Lcom/arcsoft/camera/utils/Size;->height:I

    .line 427
    :goto_1
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    sub-int/2addr v2, v0

    invoke-direct {v3, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 428
    iput v0, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 429
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mPreviewFrameLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 430
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->enableGlSurfaceView(Z)V

    .line 431
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v0

    const/16 v2, 0x2d0

    if-eqz v0, :cond_3

    .line 432
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/high16 v1, 0x42400000    # 48.0f

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {v1, p0}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p0

    rsub-int p0, p0, 0xb40

    div-int/lit8 p0, p0, 0x2

    invoke-interface {v0, v2, p0}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    goto :goto_2

    .line 434
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDefaultDisplaySize(Landroid/content/Context;)Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    .line 435
    iget-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {v3}, Lcom/arcsoft/camera/utils/CameraUtils;->getSystemNavigationBarHeight(Landroid/content/Context;)I

    move-result v3

    .line 436
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p0

    iget v4, v0, Lcom/arcsoft/camera/utils/Size;->height:I

    add-int/2addr v4, v3

    mul-int/2addr v4, v2

    iget v0, v0, Lcom/arcsoft/camera/utils/Size;->width:I

    div-int/2addr v4, v0

    add-int/2addr v4, v1

    invoke-interface {p0, v2, v4}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    :goto_2
    return-void
.end method

.method public initializeTextureView()V
    .locals 4

    .line 403
    new-instance v0, Landroid/view/TextureView;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    .line 404
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0703b7

    goto :goto_0

    :cond_0
    const v1, 0x7f0703b9

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 406
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v1

    .line 407
    iget v2, v1, Lcom/arcsoft/camera/utils/Size;->width:I

    iget v3, v1, Lcom/arcsoft/camera/utils/Size;->height:I

    if-le v2, v3, :cond_1

    iget v1, v1, Lcom/arcsoft/camera/utils/Size;->width:I

    goto :goto_1

    :cond_1
    iget v1, v1, Lcom/arcsoft/camera/utils/Size;->height:I

    .line 408
    :goto_1
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    sub-int/2addr v1, v0

    invoke-direct {v2, v3, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 409
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 410
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mPreviewFrameLayout:Landroid/widget/FrameLayout;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {v0, p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public isGaussBlurViewEnable()Z
    .locals 0

    .line 1096
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbGaussBlurViewEnable:Z

    return p0
.end method

.method public isInIntentReview()Z
    .locals 0

    .line 940
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->isInIntentReview()Z

    move-result p0

    return p0
.end method

.method public isMirrorListViewOpen()Z
    .locals 0

    .line 1386
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->isOpen()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isPageOpen()Z
    .locals 1

    .line 1394
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isTimerListViewOpen()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isResolutonListViewOpen()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isMirrorListViewOpen()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isTouchCaptureListViewOpen()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public isResolutonListViewOpen()Z
    .locals 0

    .line 1382
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->isOpen()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isShutterButtonEnabled()Z
    .locals 0

    .line 898
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->isShutterButtonEnabled()Z

    move-result p0

    return p0
.end method

.method public isTimerListViewOpen()Z
    .locals 0

    .line 1378
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->isOpen()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isTouchCaptureListViewOpen()Z
    .locals 0

    .line 1390
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->isOpen()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onBackPressed()Z
    .locals 2

    .line 350
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 351
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public onCapturing(Z)V
    .locals 1

    .line 1417
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz v0, :cond_0

    .line 1418
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->onCapturing(Z)V

    .line 1420
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    if-eqz p0, :cond_1

    .line 1421
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->onCapturing(Z)V

    :cond_1
    return-void
.end method

.method public onChangeCamera()V
    .locals 2

    .line 389
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;

    move-result-object v0

    .line 390
    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;

    move-result-object v1

    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->applyModuleSpecs(Lcom/arcsoft/camera/hardware/HardwareSpec;Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;)V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 279
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz v0, :cond_0

    .line 280
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/BottomBar;->releaseGalleryThumbnailThread()V

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 283
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/FocusOverlay;->unInit()V

    .line 284
    iput-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

    .line 286
    :cond_1
    sget-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_DISPLAY_LISTENER:Z

    if-eqz v0, :cond_2

    .line 287
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getAndroidContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "display"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v0, v2}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 289
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    if-eqz v0, :cond_3

    .line 290
    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->releaseGLView()V

    .line 291
    iput-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    :cond_3
    return-void
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 0

    .line 1445
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->updateBenchmarkViewPosition()V

    .line 1446
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->updateCustomViewPosition(Z)V

    .line 1447
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->updateCustomTextViewPosition(Z)V

    return-void
.end method

.method public onPageChanged(Z)V
    .locals 0

    .line 1100
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    .line 1102
    invoke-interface {p0}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageOpend()V

    goto :goto_0

    .line 1104
    :cond_0
    invoke-interface {p0}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageClosed()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onPause()V
    .locals 1

    const/4 v0, 0x1

    .line 335
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbPaused:Z

    .line 336
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->glRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPreviewReadyToStart()V
    .locals 2

    .line 728
    iget v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModeCoverState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    .line 729
    iput v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModeCoverState:I

    .line 730
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->setupOneShotPreviewListener()V

    :cond_0
    return-void
.end method

.method public onPreviewStarted()V
    .locals 2

    .line 736
    sget-object v0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onPreviewStarted"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 737
    iget v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModeCoverState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x3

    .line 738
    iput v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModeCoverState:I

    :cond_0
    return-void
.end method

.method public onRecording(Z)V
    .locals 0

    .line 1433
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz p0, :cond_0

    .line 1434
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->onRecording(Z)V

    :cond_0
    return-void
.end method

.method public onRenderNotify()V
    .locals 2

    .line 1127
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 328
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbPaused:Z

    if-eqz v0, :cond_0

    .line 329
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->drawGlSurfaceviewBlackScreen()V

    .line 330
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->glRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x320

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onShutterButtonClick()V
    .locals 0

    return-void
.end method

.method public onShutterLongPress()V
    .locals 0

    return-void
.end method

.method public onShutterRelease()V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    .line 773
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 774
    iput p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureWidth:I

    .line 775
    iput p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureHeight:I

    .line 777
    sget-object v0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "SurfaceTexture is available"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 778
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    if-eqz p0, :cond_0

    .line 779
    invoke-interface {p0, p1, p2, p3}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 2

    const/4 v0, 0x0

    .line 796
    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 797
    sget-object v0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "SurfaceTexture is destroyed"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 798
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    if-eqz p0, :cond_0

    .line 799
    invoke-interface {p0, p1}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 785
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 786
    iput p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureWidth:I

    .line 787
    iput p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureHeight:I

    .line 789
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    if-eqz p0, :cond_0

    .line 790
    invoke-interface {p0, p1, p2, p3}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 806
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 807
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    if-eqz p0, :cond_0

    .line 808
    invoke-interface {p0, p1}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V

    :cond_0
    return-void
.end method

.method public openMirrorListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[III",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;",
            ")V"
        }
    .end annotation

    .line 1216
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_1

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1217
    invoke-virtual/range {v0 .. v6}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->init([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    .line 1218
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x42500000    # 52.0f

    .line 1219
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1220
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/arcsoft/camera/utils/JUtils;->getWidthDip(Landroid/content/Context;)I

    move-result p2

    add-int/lit16 p2, p2, -0x12c

    add-int/lit8 p2, p2, -0x4

    int-to-float p2, p2

    .line 1221
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1222
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1224
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_0

    .line 1225
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010034

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1227
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010035

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1229
    :goto_0
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 1230
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageOpend()V

    .line 1231
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->originalOirentation:I

    const/4 p2, 0x2

    invoke-virtual {p1, p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    :cond_1
    return-void
.end method

.method public openResolutionListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[III",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;",
            ")V"
        }
    .end annotation

    .line 1195
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_1

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1196
    invoke-virtual/range {v0 .. v6}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->init([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    .line 1197
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x42500000    # 52.0f

    .line 1198
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1199
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/arcsoft/camera/utils/JUtils;->getWidthDip(Landroid/content/Context;)I

    move-result p2

    add-int/lit16 p2, p2, -0x12c

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    .line 1200
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1201
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1203
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_0

    .line 1204
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010034

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1206
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010035

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1208
    :goto_0
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 1209
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageOpend()V

    .line 1210
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->originalOirentation:I

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    :cond_1
    return-void
.end method

.method public openTimerListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[III",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;",
            ")V"
        }
    .end annotation

    .line 1131
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_1

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1132
    invoke-virtual/range {v0 .. v6}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->init([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    .line 1133
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x42500000    # 52.0f

    .line 1134
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/high16 p2, 0x40800000    # 4.0f

    .line 1135
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1136
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1138
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_0

    .line 1139
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010034

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1141
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010035

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1143
    :goto_0
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 1144
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageOpend()V

    .line 1145
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->originalOirentation:I

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    :cond_1
    return-void
.end method

.method public openTouchCaptureListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[III",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;",
            ")V"
        }
    .end annotation

    .line 1237
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_1

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 1238
    invoke-virtual/range {v0 .. v6}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->init([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    .line 1239
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x42500000    # 52.0f

    .line 1240
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1241
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/arcsoft/camera/utils/JUtils;->getWidthDip(Landroid/content/Context;)I

    move-result p2

    add-int/lit16 p2, p2, -0x12c

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    .line 1242
    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1243
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object p3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1245
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    if-nez p1, :cond_0

    .line 1246
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010034

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    goto :goto_0

    .line 1248
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    const p2, 0x7f010035

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 1250
    :goto_0
    iget-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 1251
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    invoke-interface {p1}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageOpend()V

    .line 1252
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->originalOirentation:I

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    :cond_1
    return-void
.end method

.method public prepareModuleUI()V
    .locals 4

    .line 451
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f090138

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mModuleUILayout:Landroid/widget/FrameLayout;

    .line 453
    new-instance v0, Lcom/arcsoft/camera/TextureViewHelper;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    iget-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/arcsoft/camera/TextureViewHelper;-><init>(Landroid/view/TextureView;Lcom/arcsoft/camera/CaptureLayoutHelper;Lcom/arcsoft/camera/app/CameraProvider;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    .line 454
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/TextureViewHelper;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 455
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/TextureViewHelper;->setOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 457
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f090062

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/BottomBar;

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    .line 459
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/ui/BottomBar;->init(Lcom/arcsoft/camera/app/AppController;Landroid/os/Handler;)V

    .line 461
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f090217

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/TopBar;

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    .line 462
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/TopBar;->init(Lcom/arcsoft/camera/app/AppController;)V

    .line 464
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isShowFps()Z

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, -0x10000

    if-eqz v0, :cond_0

    .line 465
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    .line 466
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 467
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 468
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 469
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 470
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->updateBenchmarkViewPosition()V

    .line 473
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isShowTimeConsuming()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 474
    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    .line 475
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 476
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 477
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 478
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimeConsumingView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 479
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->TimeConsumingView()V

    .line 482
    :cond_1
    new-instance v0, Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    .line 484
    new-instance v0, Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    .line 486
    new-instance v0, Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    .line 488
    new-instance v0, Lcom/arcsoft/camera/ui/SettingListViewLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    .line 490
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f0900e9

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/GridLines;

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGridLines:Lcom/arcsoft/camera/ui/GridLines;

    .line 491
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/TextureViewHelper;->addPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 493
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f090183

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/PreviewOverlay;

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    .line 494
    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;Lcom/arcsoft/camera/app/CameraAppUI$1;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 496
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewOverlay:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/TextureViewHelper;->addPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 499
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraRootLayout:Landroid/widget/FrameLayout;

    const v1, 0x7f0900dd

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/FocusOverlay;

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mFocusOverlay:Lcom/arcsoft/camera/ui/FocusOverlay;

    .line 501
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$3;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/CameraAppUI$3;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/TextureViewHelper;->addPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 510
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$4;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/CameraAppUI$4;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/TextureViewHelper;->addAspectRatioChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;)V

    return-void
.end method

.method public refreshGalleryThumbnail(J)V
    .locals 1

    .line 944
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz v0, :cond_0

    .line 945
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    check-cast p0, Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getMediaUriManager()Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshGalleryThumbnail(JLcom/arcsoft/camera/systemmgr/MediaUriManager;)V

    :cond_0
    return-void
.end method

.method public refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 950
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz p0, :cond_0

    .line 951
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method public removePreviewAreaChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
    .locals 0

    .line 399
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->removePreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    return-void
.end method

.method public rotateCustomAndBenchMarkView(I)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x0

    const/high16 v3, 0x42b40000    # 90.0f

    const/16 v4, -0x5a

    const/16 v5, 0x5a

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/16 v9, 0x1e

    const/16 v10, 0x15e

    const/16 v11, 0x55

    const/16 v12, 0xfa

    const/16 v13, 0xb4

    const/16 v14, -0xb4

    const/4 v15, -0x2

    if-eqz v1, :cond_8

    if-eq v1, v7, :cond_5

    if-eq v1, v6, :cond_3

    const/4 v7, 0x3

    if-eq v1, v7, :cond_1

    :cond_0
    :goto_0
    move v4, v8

    goto/16 :goto_2

    .line 634
    :cond_1
    iget v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    if-ne v1, v13, :cond_2

    .line 635
    iput v14, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    .line 636
    :cond_2
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    if-eqz v1, :cond_a

    const/high16 v7, 0x43870000    # 270.0f

    .line 637
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setRotation(F)V

    .line 638
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v12}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v7

    invoke-direct {v1, v7, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 639
    iput v11, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 640
    invoke-static {v10}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v7

    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 641
    invoke-static {v9}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v7

    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 642
    iget-object v7, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    invoke-virtual {v7, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_2

    .line 606
    :cond_3
    iget v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    if-ne v1, v4, :cond_4

    move v4, v14

    goto :goto_1

    :cond_4
    move v4, v13

    .line 610
    :goto_1
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    if-eqz v1, :cond_a

    const/high16 v7, 0x43340000    # 180.0f

    .line 611
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setRotation(F)V

    .line 612
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v12}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v7

    invoke-direct {v1, v7, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 613
    iput v11, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 614
    invoke-static {v10}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v7

    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 615
    invoke-static {v9}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v7

    iput v7, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 616
    iget-object v7, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    invoke-virtual {v7, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 621
    :cond_5
    iget v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    if-ne v1, v14, :cond_6

    .line 622
    iput v13, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    .line 623
    :cond_6
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    if-eqz v1, :cond_7

    .line 624
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setRotation(F)V

    .line 625
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v12}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v4

    invoke-direct {v1, v4, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 626
    iput v11, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 627
    invoke-static {v10}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 628
    invoke-static {v9}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 629
    iget-object v4, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    move v4, v5

    goto :goto_2

    .line 594
    :cond_8
    iget v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    if-ne v1, v14, :cond_9

    .line 595
    iput v13, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    .line 596
    :cond_9
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 597
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setRotation(F)V

    .line 598
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v12}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v4

    invoke-direct {v1, v4, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 599
    iput v11, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 600
    invoke-static {v10}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 601
    invoke-static {v9}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 602
    iget-object v4, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_0

    .line 649
    :cond_a
    :goto_2
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDumpKpiLog()Z

    move-result v1

    if-eqz v1, :cond_c

    if-eq v4, v5, :cond_b

    .line 651
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x33

    .line 652
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v3, 0xf

    .line 653
    invoke-static {v3}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 654
    iget-object v3, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 655
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setRotation(F)V

    goto :goto_3

    .line 658
    :cond_b
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x578

    invoke-direct {v1, v2, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x15

    .line 659
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v2, -0x28a

    .line 660
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 661
    iget-object v2, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setRotation(F)V

    .line 668
    :cond_c
    :goto_3
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    new-array v2, v6, [F

    iget v3, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    int-to-float v3, v3

    aput v3, v2, v8

    int-to-float v3, v4

    const/4 v5, 0x1

    aput v3, v2, v5

    const-string v3, "rotation"

    invoke-static {v1, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0x12c

    .line 669
    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 670
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 671
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    .line 673
    iput v4, v0, Lcom/arcsoft/camera/app/CameraAppUI;->mCurrentOrientation:I

    return-void
.end method

.method public rotateUI(I)V
    .locals 4

    .line 1452
    iput p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->originalOirentation:I

    .line 1453
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->rotateCustomAndBenchMarkView(I)V

    .line 1454
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz v0, :cond_0

    .line 1455
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->rotateUI(I)V

    .line 1458
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    if-eqz v0, :cond_1

    .line 1459
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/TopBar;->rotateUI(I)V

    .line 1461
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mResolutionListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 1462
    invoke-virtual {v0, p1, v1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    .line 1464
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTimerListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 1465
    invoke-virtual {v0, p1, v2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    .line 1467
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mMirrorListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_4

    const/4 v3, 0x2

    .line 1468
    invoke-virtual {v0, p1, v3}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    .line 1470
    :cond_4
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTouchCaptureListViewLayout:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    if-eqz v0, :cond_5

    .line 1471
    invoke-virtual {v0, p1, v1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->rotateUI(II)V

    :cond_5
    if-eq p1, v1, :cond_7

    const/4 v0, 0x3

    if-ne p1, v0, :cond_6

    goto :goto_0

    .line 1478
    :cond_6
    iput-boolean v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    goto :goto_1

    .line 1476
    :cond_7
    :goto_0
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mIsLandscape:Z

    :goto_1
    return-void
.end method

.method public setBenchmarkClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 685
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 686
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setBottomBarColor(I)V
    .locals 0

    .line 863
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setBackgroundColor(I)V

    return-void
.end method

.method public setBottomBarVisible(Z)V
    .locals 0

    .line 904
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setVisibility(I)V

    return-void
.end method

.method public setCustomViewClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 532
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    .line 533
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setDefaultBufferSizeToViewDimens()V
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    if-nez v1, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    invoke-virtual {v1}, Landroid/view/TextureView;->getWidth()I

    move-result v1

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureView:Landroid/view/TextureView;

    invoke-virtual {p0}, Landroid/view/TextureView;->getHeight()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    return-void

    .line 225
    :cond_1
    :goto_0
    sget-object p0, Lcom/arcsoft/camera/app/CameraAppUI;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Could not set SurfaceTexture default buffer dimensions, not yet setup"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public setGalleryButtonEnabled(Z)V
    .locals 2

    .line 885
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$6;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI$6;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;Z)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/BottomBar;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setGlSurfaceviewOrientationMirror(IZ)V
    .locals 0

    .line 1045
    iput p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mDisplayOrientation:I

    .line 1046
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    if-nez p0, :cond_0

    return-void

    .line 1048
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setOrientationMirror(IZ)V

    return-void
.end method

.method public setGlSurfaceviewPreviewSize(II)V
    .locals 5

    .line 1018
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    if-nez v0, :cond_0

    return-void

    .line 1020
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 1021
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, 0x7f0703b7

    goto :goto_0

    :cond_1
    const v2, 0x7f0703b9

    :goto_0
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1023
    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v3

    if-eqz v3, :cond_2

    const v3, 0x7f0703b8

    goto :goto_1

    :cond_2
    const v3, 0x7f0703ba

    :goto_1
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 1025
    iget-object v3, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0703bc

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 1026
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v4

    if-eqz v4, :cond_4

    if-ne p1, p2, :cond_3

    add-int/2addr v1, v2

    .line 1027
    :cond_3
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_2

    :cond_4
    if-ne p1, p2, :cond_5

    .line 1030
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_2

    :cond_5
    mul-int/lit8 v2, p1, 0x3

    mul-int/lit8 v4, p2, 0x4

    if-ne v2, v4, :cond_6

    .line 1032
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_2

    .line 1034
    :cond_6
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1038
    :goto_2
    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1039
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGLSurfaceView:Lcom/arcsoft/camera/utils/StreamPreviewGL;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setPreviewSize(II)V

    return-void
.end method

.method public setOnPageStateChangeListener(Lcom/arcsoft/camera/module/PageStateChangeListener;)V
    .locals 0

    .line 1401
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPageStateChangeListener:Lcom/arcsoft/camera/module/PageStateChangeListener;

    return-void
.end method

.method public setPauseStatus(Z)V
    .locals 0

    .line 340
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbPaused:Z

    return-void
.end method

.method public setPreviewStatusListener(Lcom/arcsoft/camera/ui/PreviewStatusListener;)V
    .locals 0

    .line 366
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraPreviewStatusListener:Lcom/arcsoft/camera/ui/PreviewStatusListener;

    if-eqz p1, :cond_0

    .line 368
    invoke-direct {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->onPreviewListenerChanged()V

    :cond_0
    return-void
.end method

.method public setShutterButtonEnabled(Z)V
    .locals 0

    .line 870
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonEnabled(Z)V

    return-void
.end method

.method public setShutterButtonImportantToA11y(Z)V
    .locals 0

    .line 894
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonImportantToA11y(Z)V

    return-void
.end method

.method public setShutterButtonState(Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;)V
    .locals 2

    .line 876
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$5;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI$5;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/BottomBar;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public showBenchmarkView(Z)V
    .locals 2

    .line 691
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v1, ""

    .line 692
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 693
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showBottomBar()V
    .locals 1

    .line 828
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->setVisibility(I)V

    return-void
.end method

.method public showBottomBarExceptShutterBtn()V
    .locals 1

    .line 844
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->showBottomBarExceptShutterBtn(I)V

    return-void
.end method

.method public showCustomImageView(Z)V
    .locals 2

    .line 538
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 539
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    if-eqz p1, :cond_1

    .line 541
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    const p1, 0x7f080190

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public showCustomTextView(Z)V
    .locals 0

    .line 546
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 547
    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showGalleryThumbnail(Z)V
    .locals 0

    .line 956
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    if-eqz p0, :cond_0

    .line 957
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->showGallery(Z)V

    :cond_0
    return-void
.end method

.method public showGridLines()V
    .locals 1

    .line 813
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraGridLines:Lcom/arcsoft/camera/ui/GridLines;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 814
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/GridLines;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public showShutterBtn()V
    .locals 0

    .line 832
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUIBottomBar:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->showShutterBtn()V

    return-void
.end method

.method public showTopBar()V
    .locals 1

    .line 853
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mUITopBar:Lcom/arcsoft/camera/ui/TopBar;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/TopBar;->setVisibility(I)V

    return-void
.end method

.method public startCaptureFeedback()V
    .locals 1

    .line 1483
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCaptureFeedback:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedback;

    if-eqz p0, :cond_0

    .line 1484
    invoke-static {}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory;->createDefaultAnimation()Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedback;->start(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;)V

    :cond_0
    return-void
.end method

.method public transitionToCancel()V
    .locals 2

    .line 922
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;

    move-result-object v0

    .line 923
    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;

    move-result-object v1

    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->applyModuleSpecs(Lcom/arcsoft/camera/hardware/HardwareSpec;Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;)V

    return-void
.end method

.method public transitionToCapture()V
    .locals 2

    .line 916
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;

    move-result-object v0

    .line 917
    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;

    move-result-object v1

    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->applyModuleSpecs(Lcom/arcsoft/camera/hardware/HardwareSpec;Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;)V

    return-void
.end method

.method public transitionToIntentLayout()V
    .locals 2

    .line 928
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;

    move-result-object v0

    .line 929
    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;

    move-result-object v1

    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->applyModuleSpecs(Lcom/arcsoft/camera/hardware/HardwareSpec;Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;)V

    return-void
.end method

.method public transitionToIntentReviewLayout()V
    .locals 2

    .line 934
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;

    move-result-object v0

    .line 935
    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;

    move-result-object v1

    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->applyModuleSpecs(Lcom/arcsoft/camera/hardware/HardwareSpec;Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;)V

    return-void
.end method

.method public updateBenchmarkViewPosition()V
    .locals 2

    .line 698
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 699
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x33

    .line 700
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v1, 0x90

    .line 701
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 702
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mBenchmarkTextView:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method public updateCustomTextViewPosition(Z)V
    .locals 4

    .line 571
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/16 v0, 0x1e

    const/4 v1, -0x2

    const/16 v2, 0xfa

    if-eqz p1, :cond_0

    .line 573
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v2}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v3

    invoke-direct {p1, v3, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x35

    .line 574
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 575
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 576
    invoke-static {v2}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 577
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 580
    :cond_0
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v2}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v2

    invoke-direct {p1, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x55

    .line 581
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v1, 0x15e

    .line 582
    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v1

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 583
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 584
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCustomTextView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateCustomViewPosition(Z)V
    .locals 2

    .line 552
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    const/16 v0, 0x1e

    const/4 v1, -0x2

    if-eqz p1, :cond_0

    .line 554
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x35

    .line 555
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 556
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v0, 0xfa

    .line 557
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 558
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 561
    :cond_0
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0x55

    .line 562
    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v1, 0x15e

    .line 563
    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v1

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 564
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 565
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mCameraCustomImageView:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public updateForceFlashEnable(Z)V
    .locals 0

    .line 996
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mbForceFlashEnable:Z

    return-void
.end method

.method public updatePreviewAspectRatio(F)V
    .locals 0

    .line 218
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->updateAspectRatio(F)V

    return-void
.end method

.method public updatePreviewTransform(Landroid/graphics/Matrix;)V
    .locals 0

    .line 243
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->updateTransform(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public updatePreviewTransformFullscreen(Landroid/graphics/Matrix;F)V
    .locals 0

    .line 233
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI;->mTextureViewHelper:Lcom/arcsoft/camera/TextureViewHelper;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/TextureViewHelper;->updateTransformFullScreen(Landroid/graphics/Matrix;F)V

    return-void
.end method
