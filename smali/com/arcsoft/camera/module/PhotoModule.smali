.class public Lcom/arcsoft/camera/module/PhotoModule;
.super Lcom/arcsoft/camera/module/CameraModule;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera/PhotoController;
.implements Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;
.implements Lcom/arcsoft/camera/FocusOverlayManager$MyListener;
.implements Landroid/hardware/SensorEventListener;
.implements Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;
.implements Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;
.implements Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/module/PhotoModule$AutoFocusMoveCb;,
        Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;,
        Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;,
        Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;,
        Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;,
        Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;,
        Lcom/arcsoft/camera/module/PhotoModule$MainHandler;,
        Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;,
        Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;,
        Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;,
        Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;,
        Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;,
        Lcom/arcsoft/camera/module/PhotoModule$LocationDialogCb;
    }
.end annotation


# static fields
.field protected static final COLOR_FORMAT_NV12:I = 0x2

.field protected static final COLOR_FORMAT_NV21:I = 0x1

.field protected static final DEBUG_IMAGE_PREFIX:Ljava/lang/String; = "DEBUG_"

.field private static final DRAW_FACE_FRAME_INTERVAL:I = 0x2

.field private static final FACE_FRAME_INTERVAL:I = 0xa

.field private static final FILE_SELECT_FINISHED:I = 0xfffff

.field private static final FLASH_MODE:[Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final MSG_FIRST_TIME_INIT:I = 0x1

.field private static final MSG_SET_CAMERA_PARAMETERS_WHEN_IDLE:I = 0x2

.field protected static final ON_RESUME_TASKS_DELAY_MSEC:I = 0x14

.field protected static final TEMPCROPFILENAME:Ljava/lang/String; = "crop-temp"

.field protected static final UPDATE_PARAM_ALL:I = -0x1

.field private static final UPDATE_PARAM_INITIALIZE:I = 0x1

.field private static final UPDATE_PARAM_PREFERENCE:I = 0x4

.field private static final UPDATE_PARAM_ZOOM:I = 0x2

.field private static final mGData:[F

.field private static final mMData:[F

.field private static final mR:[F


# instance fields
.field private bKeydownReturn:Z

.field private bPageClosing:Z

.field private bReadeyToTouchCap:Z

.field private bTouchWhenCountdown:Z

.field private displaySize:Lcom/arcsoft/camera/utils/Size;

.field private focusKeyDown:Z

.field private lastX:F

.field private lastY:F

.field protected mActivity:Landroid/app/Activity;

.field protected mAeLockSupported:Z

.field protected mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field protected mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

.field protected final mAutoFocusCb:Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;

.field protected final mAutoFocusMoveCb:Ljava/lang/Object;

.field protected mAutoFocusTime:J

.field protected mAwbLockSupported:Z

.field protected final mBottomBarClickCallback:Landroid/view/View$OnClickListener;

.field protected final mBottomBarTouchCallback:Landroid/view/View$OnTouchListener;

.field protected mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

.field protected mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

.field protected mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

.field private final mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

.field protected mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

.field protected mCameraId:I

.field private mCameraPreviewParamsReady:Z

.field mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

.field protected mCameraState:I

.field private mCancelCountdownByHalfPress:Z

.field protected mCaptureStartTime:J

.field private mClickedTime:J

.field protected final mColorFormat:I

.field protected mCompareOrgImage:Ljava/lang/String;

.field protected mCompareResImage:Ljava/lang/String;

.field protected mContentResolver:Landroid/content/ContentResolver;

.field protected mContinuousFocusSupported:Z

.field private mCurrentSaveFile:Ljava/lang/String;

.field protected mDebugUri:Landroid/net/Uri;

.field protected mDetectType:I

.field protected mDisplayOrientation:I

.field protected mDisplayRotation:I

.field protected final mDoSnapRunnable:Ljava/lang/Runnable;

.field private mEnablePreviewCallback:Z

.field protected final mErrorCb:Lcom/arcsoft/camera/CameraErrorCallback;

.field protected mExifExpouseTime:J

.field protected mExifISO:I

.field protected mExifThumbnail:Landroid/graphics/Bitmap;

.field protected mFaceCount:I

.field private mFaceFrameCount:I

.field protected mFaceOrientation:I

.field protected mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

.field protected mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

.field protected volatile mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

.field protected mFileDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field private mFilePath:Ljava/lang/String;

.field private mFirstTimeInited:Z

.field protected mFocusAreaSupported:Z

.field protected mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

.field protected mFocusStartTime:J

.field protected mHeading:I

.field private mHeight:I

.field protected mIsCaptureProcessing:Z

.field protected mIsCapturing:Z

.field protected mIsDrawscreen:Z

.field protected mIsFaceDetectionStarted:Z

.field private mIsLockAE:Z

.field protected mIsNeedApplyMoreTimeForScene:Z

.field protected mJpegPictureCbTime:J

.field protected mJpegRotation:I

.field private mLastPreviewCbHeight:I

.field private mLastPreviewCbWidth:I

.field protected mMeteringAreaSupported:Z

.field protected mMirror:Z

.field private final mMirrorSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

.field protected final mMyHandler:Landroid/os/Handler;

.field protected mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

.field protected final mOnMediaSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

.field protected mOnResumeTime:J

.field protected mOrientation:I

.field protected mPaused:Z

.field protected mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

.field protected final mPostViewPictureCb:Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;

.field protected mPostViewPictureCbTime:J

.field protected final mPreviewDataCb:Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;

.field protected mPreviewDataLen:I

.field protected mPreviewHeight:I

.field protected mPreviewRatioChanged:Z

.field protected mPreviewRltData0:[B

.field protected mPreviewRltData1:[B

.field protected mPreviewWidth:I

.field private final mResolutionSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

.field private mResultFilePath:Ljava/lang/String;

.field private final mResumeTaskRunnable:Ljava/lang/Runnable;

.field private mSelectedView:Landroid/view/View;

.field protected mSensorMgr:Landroid/hardware/SensorManager;

.field protected mSensorOrientation:I

.field protected mShutterCbTime:J

.field protected mShutterLag:J

.field protected mSnapshotOnIdle:Z

.field private final mTimerSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

.field protected final mTopBarCallback:Landroid/view/View$OnClickListener;

.field private mTouchCap:Z

.field private final mTouchCaptureSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

.field private mUpdateSet:I

.field protected mVolumeButtonClickedFlag:Z

.field protected mWideZoomValue:F

.field private mWidth:I

.field protected mZoomValue:F

.field protected mbAutoPhotoView:Z

.field protected mbCaptureMirror:Z

.field protected mbLock3A:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 133
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "PhotoModule"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x3

    new-array v1, v0, [F

    .line 212
    sput-object v1, Lcom/arcsoft/camera/module/PhotoModule;->mGData:[F

    new-array v1, v0, [F

    .line 213
    sput-object v1, Lcom/arcsoft/camera/module/PhotoModule;->mMData:[F

    const/16 v1, 0x10

    new-array v1, v1, [F

    .line 214
    sput-object v1, Lcom/arcsoft/camera/module/PhotoModule;->mR:[F

    new-array v0, v0, [Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 249
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->ON:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lcom/arcsoft/camera/module/PhotoModule;->FLASH_MODE:[Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;)V
    .locals 3

    .line 686
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/CameraModule;-><init>(Lcom/arcsoft/camera/app/AppController;)V

    const/4 p1, 0x0

    .line 140
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 141
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    .line 142
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v0, 0x0

    .line 144
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    .line 145
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 146
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 147
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    .line 148
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mUpdateSet:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 151
    iput v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mWideZoomValue:F

    .line 154
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mVolumeButtonClickedFlag:Z

    .line 163
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mOrientation:I

    const/4 v1, 0x3

    .line 164
    iput v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceOrientation:I

    .line 168
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    .line 182
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    .line 183
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSnapshotOnIdle:Z

    .line 184
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    .line 187
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCancelCountdownByHalfPress:Z

    .line 192
    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera/module/PhotoModule$1;)V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPostViewPictureCb:Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;

    .line 193
    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera/module/PhotoModule$1;)V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewDataCb:Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;

    .line 194
    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera/module/PhotoModule$1;)V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAutoFocusCb:Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;

    .line 195
    sget-boolean v1, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_AUTO_FOCUS_MOVE_CALLBACK:Z

    if-eqz v1, :cond_0

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusMoveCb;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$AutoFocusMoveCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera/module/PhotoModule$1;)V

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAutoFocusMoveCb:Ljava/lang/Object;

    .line 196
    new-instance v1, Lcom/arcsoft/camera/CameraErrorCallback;

    invoke-direct {v1}, Lcom/arcsoft/camera/CameraErrorCallback;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mErrorCb:Lcom/arcsoft/camera/CameraErrorCallback;

    .line 200
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    .line 201
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    .line 203
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    .line 207
    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$MainHandler;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/PhotoModule$MainHandler;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    .line 208
    new-instance v1, Lcom/arcsoft/camera/utils/NamedImages;

    invoke-direct {v1}, Lcom/arcsoft/camera/utils/NamedImages;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

    .line 210
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    const/4 v1, -0x1

    .line 215
    iput v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mHeading:I

    .line 220
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraPreviewParamsReady:Z

    .line 222
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbWidth:I

    .line 223
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbHeight:I

    .line 225
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceFrameCount:I

    .line 239
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    .line 240
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    .line 241
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewDataLen:I

    .line 245
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCurrentSaveFile:Ljava/lang/String;

    .line 246
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResultFilePath:Ljava/lang/String;

    .line 247
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mEnablePreviewCallback:Z

    .line 252
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFileDataList:Ljava/util/List;

    .line 253
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFilePath:Ljava/lang/String;

    .line 254
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mWidth:I

    .line 255
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mHeight:I

    .line 256
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifISO:I

    const-wide/16 v1, 0x0

    .line 257
    iput-wide v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifExpouseTime:J

    .line 258
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    .line 261
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSelectedView:Landroid/view/View;

    .line 267
    iput-wide v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mClickedTime:J

    .line 268
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    .line 269
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    .line 270
    new-instance v1, Lcom/arcsoft/camera/engine/def/MAreaMatrix;

    invoke-direct {v1}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

    .line 271
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    .line 272
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    .line 273
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDetectType:I

    .line 274
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    .line 275
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->focusKeyDown:Z

    const/4 v1, 0x1

    .line 279
    iput v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mColorFormat:I

    .line 280
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRltData0:[B

    .line 281
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRltData1:[B

    .line 282
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRatioChanged:Z

    const/4 p1, 0x0

    .line 284
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->lastX:F

    .line 285
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->lastY:F

    .line 286
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bReadeyToTouchCap:Z

    .line 287
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bTouchWhenCountdown:Z

    .line 288
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bKeydownReturn:Z

    .line 289
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCapturing:Z

    .line 290
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCaptureProcessing:Z

    .line 291
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsDrawscreen:Z

    .line 293
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bPageClosing:Z

    .line 349
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mOnMediaSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    .line 350
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$3;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$3;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResumeTaskRunnable:Ljava/lang/Runnable;

    .line 356
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$4;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$4;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDoSnapRunnable:Ljava/lang/Runnable;

    .line 363
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$5;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$5;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTimerSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 380
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$6;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$6;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResolutionSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 401
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$7;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$7;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirrorSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 415
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$8;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$8;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCaptureSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 430
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$9;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$9;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    .line 447
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$BottomBarClickListener;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mBottomBarClickCallback:Landroid/view/View$OnClickListener;

    .line 489
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$BottomBarTouchListener;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mBottomBarTouchCallback:Landroid/view/View$OnTouchListener;

    .line 597
    new-instance p1, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/PhotoModule$TopBarClickListener;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTopBarCallback:Landroid/view/View$OnClickListener;

    .line 3141
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsNeedApplyMoreTimeForScene:Z

    return-void
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersWhiteBalance()V

    return-void
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->clickRecord()V

    return-void
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->clickGallery()V

    return-void
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onTimerCancleClick()V

    return-void
.end method

.method static synthetic access$1400(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->hideWholeUIExceptShutterButton()V

    return-void
.end method

.method static synthetic access$1502(Lcom/arcsoft/camera/module/PhotoModule;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->focusKeyDown:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->showWholeUIExceptShutterButton()V

    return-void
.end method

.method static synthetic access$1700(Lcom/arcsoft/camera/module/PhotoModule;)Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bPageClosing:Z

    return p0
.end method

.method static synthetic access$1702(Lcom/arcsoft/camera/module/PhotoModule;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bPageClosing:Z

    return p1
.end method

.method static synthetic access$1800(Lcom/arcsoft/camera/module/PhotoModule;)Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    return p0
.end method

.method static synthetic access$1802(Lcom/arcsoft/camera/module/PhotoModule;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    return p1
.end method

.method static synthetic access$1900(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->switchCamera()V

    return-void
.end method

.method static synthetic access$2002(Lcom/arcsoft/camera/module/PhotoModule;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSelectedView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->openTimerListView()V

    return-void
.end method

.method static synthetic access$2200(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->openResolutionListView()V

    return-void
.end method

.method static synthetic access$2300(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->openMirrorListView()V

    return-void
.end method

.method static synthetic access$2400(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->openTouchCaptureListView()V

    return-void
.end method

.method static synthetic access$2500(Lcom/arcsoft/camera/module/PhotoModule;I)V
    .locals 0

    .line 128
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraParamWhenIdle(I)V

    return-void
.end method

.method static synthetic access$2600(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->initFirstTime()V

    return-void
.end method

.method static synthetic access$2700(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkDisplayRotation()V

    return-void
.end method

.method static synthetic access$2800(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->animateAfterShutter()V

    return-void
.end method

.method static synthetic access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 128
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/module/PhotoModule;)Ljava/lang/String;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFilePath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onResumeTasks()V

    return-void
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V
    .locals 0

    .line 128
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->closePage(Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V
    .locals 0

    .line 128
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->initCapabilities(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    return-void
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersAntibanding()V

    return-void
.end method

.method private addIdleHandler()V
    .locals 2

    .line 1025
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    .line 1026
    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$11;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/PhotoModule$11;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    return-void
.end method

.method private animateAfterShutter()V
    .locals 1

    .line 1391
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->clearFocusUI()V

    .line 1392
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->startCaptureFeedback()V

    return-void
.end method

.method private cancelCountDown()V
    .locals 1

    .line 828
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 829
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->cancelCountDown()V

    .line 830
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->hideTimerCancleBtn()V

    :cond_0
    return-void
.end method

.method private checkDisplayRotation()V
    .locals 4

    .line 814
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayRotation:I

    if-eq v0, v1, :cond_0

    .line 815
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setDisplayOrientation()V

    .line 817
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mOnResumeTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 818
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$10;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/PhotoModule$10;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method private checkForShutterClick()Z
    .locals 9

    .line 1642
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    const/4 v2, 0x4

    if-eq v0, v2, :cond_8

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1646
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getStorageSpaceInBytes()J

    move-result-wide v2

    const-wide/32 v4, 0x2faf080

    cmp-long v0, v2, v4

    if-gtz v0, :cond_1

    .line 1647
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Not enough space or storage not ready. remaining="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getStorageSpaceInBytes()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1657
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mVolumeButtonClickedFlag:Z

    return v1

    .line 1660
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isCameraShutterEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 1662
    :cond_2
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsDrawscreen:Z

    if-nez v0, :cond_3

    return v1

    .line 1665
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    .line 1666
    invoke-static {}, Lcom/arcsoft/camera/Storage;->getAvailableSpace()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    cmp-long v0, v3, v5

    if-eqz v0, :cond_6

    const-wide/16 v5, -0x3

    cmp-long v0, v3, v5

    if-eqz v0, :cond_6

    const-wide/16 v5, -0x2

    cmp-long v0, v3, v5

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    long-to-double v5, v3

    const-wide/high16 v7, 0x4090000000000000L    # 1024.0

    div-double/2addr v5, v7

    div-double/2addr v5, v7

    double-to-int v0, v5

    int-to-double v5, v0

    const-wide/high16 v7, 0x404e000000000000L    # 60.0

    cmpg-double v0, v5, v7

    if-gez v0, :cond_5

    goto :goto_0

    :cond_5
    move v0, v1

    goto :goto_1

    :cond_6
    :goto_0
    move v0, v2

    :goto_1
    if-eqz v0, :cond_7

    .line 1678
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/PhotoUI;->onMemoryInsufficient(JZ)V

    return v1

    :cond_7
    return v2

    .line 1643
    :cond_8
    :goto_2
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mVolumeButtonClickedFlag:Z

    return v1
.end method

.method private checkForSingleTag()Z
    .locals 2

    .line 2157
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 2160
    :cond_0
    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method private checkStartFace()Z
    .locals 3

    .line 1054
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkStartFace : mIsFaceDetectionStarted = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1055
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1057
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->isFaceDetectionEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 1059
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method private clickGallery()V
    .locals 2

    .line 744
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 745
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    .line 747
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isNeedCompareView()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCompareOrgImage:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCompareResImage:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 748
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {p0, v0, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->showCompareView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 749
    :cond_1
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getLoadFileType()Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NONE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    if-eq v0, v1, :cond_2

    .line 750
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->showFileChooser()V

    goto :goto_0

    .line 752
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->onGallerySelected()V

    :goto_0
    return-void
.end method

.method private clickRecord()V
    .locals 2

    .line 736
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    .line 737
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 738
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    .line 740
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/PhotoModule$StorageUpdateListener;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    return-void
.end method

.method private closePage(Z)V
    .locals 1

    .line 690
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 691
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    :cond_0
    return-void
.end method

.method private dumpKpiLog(Z)V
    .locals 2

    .line 3421
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDumpKpiLog()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3422
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$15;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$15;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private static filterItems(Ljava/util/Set;[Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)[I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;",
            ">;[",
            "Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;",
            ")[I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-nez p0, :cond_0

    goto :goto_1

    .line 3685
    :cond_0
    array-length v1, p1

    .line 3686
    new-array v1, v1, [I

    .line 3687
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_2

    .line 3688
    aget-object v2, p1, v0

    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    .line 3689
    aput v2, v1, v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object v1

    :cond_3
    :goto_1
    new-array p0, v0, [I

    return-object p0
.end method

.method private getFileCount(Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;)I
    .locals 1

    .line 3756
    sget-object p0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->BURST_PMK:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    if-ne p1, p0, :cond_0

    const/16 p0, 0x64

    return p0

    .line 3758
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NIGHTHAWK:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const/4 v0, 0x1

    if-ne p1, p0, :cond_1

    return v0

    .line 3760
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->SMART_DENOISE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    if-ne p1, p0, :cond_2

    return v0

    .line 3762
    :cond_2
    sget-object p0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->DLIGHT:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    if-ne p1, p0, :cond_3

    return v0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method private getLocation()Landroid/location/Location;
    .locals 3

    .line 1284
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 1285
    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_recordlocation_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1287
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v0

    .line 1288
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-static {p0, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->setGPSParam(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/location/Location;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getValidSize([I)I
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 3672
    :cond_0
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_2

    .line 3673
    aget v3, p0, v0

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private helpCallbackUpdateSize(Lcom/arcsoft/camera2/portability/Size;)V
    .locals 3

    .line 3407
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbWidth:I

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbHeight:I

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    if-eq v0, v1, :cond_2

    .line 3408
    :cond_0
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbWidth:I

    .line 3409
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbHeight:I

    .line 3410
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    .line 3411
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3412
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v2

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->addCallbackBuffer([B)V

    .line 3413
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v2

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->addCallbackBuffer([B)V

    .line 3414
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v2

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x2

    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->addCallbackBuffer([B)V

    .line 3416
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->getPreviewProcessHandler()Landroid/os/Handler;

    move-result-object v1

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewDataCb:Lcom/arcsoft/camera/module/PhotoModule$PreviewDataCb;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    .line 3417
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPreviewCallback enable size "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private helpCamera2PictureSize(Ljava/lang/String;)V
    .locals 9

    .line 3007
    invoke-static {p1}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/Size;

    move-result-object p1

    .line 3008
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setSizesLocked(Z)V

    .line 3009
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPhotoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 3010
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->setSizesLocked(Z)V

    .line 3011
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->getPreviewRatioString(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v0

    .line 3012
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "pref_preview_ratio_front_key"

    goto :goto_0

    :cond_0
    const-string v3, "pref_preview_ratio_back_key"

    .line 3013
    :goto_0
    iget-object v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v4}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v4

    const-string v5, "default_scope"

    invoke-virtual {v4, v5, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 3014
    sget-object v6, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "helpPictureSize: previewRatio = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",before preferencePreviewRatio = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 3015
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 3016
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p1

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 3017
    invoke-virtual {v1, v5, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3016
    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getAspectRatioString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3018
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getAspectRatioString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3019
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeAspectRatioSetting(Ljava/lang/String;Ljava/lang/String;)V

    .line 3020
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v5, v3, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 3022
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStopped()V

    .line 3023
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    .line 3025
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopPreview()V

    .line 3026
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPhotoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 3027
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    .line 3029
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->closePreviewTexture()V

    .line 3030
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 3031
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreview()V

    .line 3032
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    :goto_1
    return-void
.end method

.method private helpPictureSize(Ljava/lang/String;)V
    .locals 6

    .line 2992
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    .line 2993
    invoke-static {p1}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/Size;

    move-result-object p1

    .line 2994
    invoke-virtual {p0, v0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->checkSize(Lcom/arcsoft/camera2/portability/Size;Lcom/arcsoft/camera2/portability/Size;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2995
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPhotoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 2997
    :cond_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->getPreviewRatioString(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object p1

    .line 2998
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "pref_preview_ratio_front_key"

    goto :goto_0

    :cond_1
    const-string v0, "pref_preview_ratio_back_key"

    .line 2999
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v2, "default_scope"

    invoke-virtual {v1, v2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3000
    sget-object v3, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "helpPictureSize: previewRatio = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",before preferencePreviewRatio = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    .line 3001
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 3002
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p0

    invoke-virtual {p0, v2, v0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private hideWholeUI()V
    .locals 2

    .line 1599
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showZoomBar(Z)V

    .line 1600
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showSecondIndicators(Z)V

    .line 1601
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 1602
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->hideReview()V

    .line 1603
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideBottomBar()V

    .line 1604
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideTopBar()V

    return-void
.end method

.method private hideWholeUIExceptShutterButton()V
    .locals 2

    const/4 v0, 0x0

    .line 1608
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->closePage(Z)V

    .line 1609
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->showZoomBar(Z)V

    .line 1610
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->showSecondIndicators(Z)V

    .line 1611
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 1612
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->hideReview()V

    .line 1613
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideTopBar()V

    .line 1614
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideBottomBarExceptShutterBtn()V

    return-void
.end method

.method private ifMoved(FFFF)Z
    .locals 0

    sub-float/2addr p3, p1

    .line 2059
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p0

    sub-float/2addr p4, p2

    .line 2060
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x42480000    # 50.0f

    cmpg-float p0, p0, p2

    if-gtz p0, :cond_0

    cmpg-float p0, p1, p2

    if-gtz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private initCapabilities(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V
    .locals 1

    .line 3478
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusAreaSupported:Z

    .line 3479
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMeteringAreaSupported:Z

    .line 3480
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_EXPOSURE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAeLockSupported:Z

    .line 3481
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_WHITE_BALANCE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAwbLockSupported:Z

    .line 3482
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mContinuousFocusSupported:Z

    return-void
.end method

.method private initFirstTime()V
    .locals 1

    .line 1036
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    if-eqz v0, :cond_0

    return-void

    .line 1038
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-eqz v0, :cond_1

    return-void

    .line 1041
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraServices;->getMemoryManager()Lcom/arcsoft/camera/app/MemoryManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/MemoryManager;->addListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V

    .line 1042
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->addIdleHandler()V

    const/4 v0, 0x1

    .line 1044
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    .line 1045
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    return-void
.end method

.method private initSecondTime()V
    .locals 2

    .line 1049
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraServices;->getMemoryManager()Lcom/arcsoft/camera/app/MemoryManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/MemoryManager;->addListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V

    .line 1050
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera/PhotoUI;->initSecondTime(Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera2/portability/CameraSettings;)V

    return-void
.end method

.method private initializeFocusManager()V
    .locals 9

    .line 1783
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_0

    .line 1784
    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->removeMessages()V

    goto :goto_1

    .line 1786
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirror:Z

    .line 1787
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030007

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 1788
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1789
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    .line 1790
    array-length v2, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, v0, v4

    .line 1791
    invoke-virtual {v1, v5}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->focusModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 1793
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1796
    :cond_2
    new-instance v0, Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    iget-boolean v6, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirror:Z

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    .line 1798
    invoke-virtual {v1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/PhotoUI;->getFocusUI()Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    move-result-object v8

    move-object v1, v0

    move-object v5, p0

    invoke-direct/range {v1 .. v8}, Lcom/arcsoft/camera/FocusOverlayManager;-><init>(Lcom/arcsoft/camera/app/AppController;Ljava/util/List;Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera/FocusOverlayManager$MyListener;ZLandroid/os/Looper;Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    .line 1800
    :goto_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->addCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 1801
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/FocusOverlayManager;->updateCapabilities(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    return-void
.end method

.method private isResumeFromLockscreen()Z
    .locals 1

    .line 1809
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.media.action.STILL_IMAGE_CAMERA"

    .line 1810
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.media.action.STILL_IMAGE_CAMERA_SECURE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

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

.method private onResumeTasks()V
    .locals 3

    .line 1735
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 1738
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Executing onResumeTasks."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1740
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_1

    .line 1741
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->addCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 1743
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->addCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    const-wide/16 v0, 0x0

    .line 1745
    iput-wide v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mJpegPictureCbTime:J

    .line 1747
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resetZoomValue()V

    .line 1749
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mOnResumeTime:J

    .line 1750
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkDisplayRotation()V

    .line 1752
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 1753
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 1755
    :cond_2
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->initSecondTime()V

    .line 1758
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    const/4 v1, 0x3

    if-eqz v0, :cond_3

    .line 1760
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    invoke-virtual {v2, p0, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 1763
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1765
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    invoke-virtual {v2, p0, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_4
    return-void
.end method

.method private onTimerCancleClick()V
    .locals 2

    .line 1634
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1635
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->cancelCountDown()V

    .line 1636
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 1637
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    :cond_0
    return-void
.end method

.method private openCameraCommon()V
    .locals 3

    .line 1015
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/PhotoUI;->onCameraOpened(Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera2/portability/CameraSettings;)V

    .line 1016
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCameraSceneMode()V

    return-void
.end method

.method private openMirrorListView()V
    .locals 9

    .line 945
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const v1, 0x7f03001c

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v3

    .line 946
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03001d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 947
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 949
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v2, "default_scope"

    const-string v4, "pref_camera_mirror_key"

    invoke-virtual {v1, v2, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v6, v1, 0x1

    const/4 v1, 0x0

    .line 951
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 952
    aget-object v2, v0, v1

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 954
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v4, 0x0

    const v5, 0x7f10005d

    iget-object v8, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirrorSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    invoke-virtual/range {v2 .. v8}, Lcom/arcsoft/camera/app/CameraAppUI;->openMirrorListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    return-void
.end method

.method private openResolutionListView()V
    .locals 9

    .line 917
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const v1, 0x7f03001b

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v3

    .line 920
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const v2, 0x7f030019

    invoke-static {v0, v2}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v4

    .line 923
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 926
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 930
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->isFrontCamera()Z

    move-result v1

    const-string v2, "default_scope"

    if-eqz v1, :cond_0

    .line 931
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v5, "pref_camera_picturesize_front_key"

    invoke-virtual {v1, v2, v5}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 933
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v5, "pref_camera_picturesize_back_key"

    invoke-virtual {v1, v2, v5}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const/4 v2, 0x0

    move v6, v2

    .line 935
    :goto_1
    array-length v5, v0

    if-ge v2, v5, :cond_2

    .line 936
    aget-object v5, v0, v2

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v6, v2

    .line 939
    :cond_1
    aget-object v5, v0, v2

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 941
    :cond_2
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const v5, 0x7f100079

    iget-object v8, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResolutionSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    invoke-virtual/range {v2 .. v8}, Lcom/arcsoft/camera/app/CameraAppUI;->openResolutionListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    return-void
.end method

.method private openTimerListView()V
    .locals 9

    .line 971
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const v1, 0x7f03001e

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v4

    .line 972
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const v1, 0x7f03001f

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v3

    .line 973
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030020

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    .line 974
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 976
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v5, "pref_camera_countdown_duration_key"

    invoke-virtual {v1, v2, v5}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x0

    move v6, v2

    .line 977
    :goto_0
    array-length v5, v0

    if-ge v2, v5, :cond_1

    .line 978
    aget v5, v0, v2

    if-ne v5, v1, :cond_0

    move v6, v2

    .line 981
    :cond_0
    aget v5, v0, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 983
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const v5, 0x7f100071

    iget-object v8, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTimerSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    invoke-virtual/range {v2 .. v8}, Lcom/arcsoft/camera/app/CameraAppUI;->openTimerListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    return-void
.end method

.method private openTouchCaptureListView()V
    .locals 9

    .line 958
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const v1, 0x7f03001c

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v3

    .line 959
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03001d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 960
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 962
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v2, "default_scope"

    const-string v4, "pref_camera_touchcapture_key"

    invoke-virtual {v1, v2, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v6, v1, 0x1

    const/4 v1, 0x0

    .line 964
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 965
    aget-object v2, v0, v1

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 967
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v4, 0x0

    const v5, 0x7f10007f

    iget-object v8, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCaptureSettingCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    invoke-virtual/range {v2 .. v8}, Lcom/arcsoft/camera/app/CameraAppUI;->openTouchCaptureListView([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V

    return-void
.end method

.method private overrideCameraSettings(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V
    .locals 4

    .line 1451
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v0

    .line 1452
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 1453
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->NO_FLASH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    invoke-virtual {v2, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1454
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "pref_camera_flashmode_key"

    invoke-virtual {v1, v2, v3, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1456
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pref_camera_focusmode_key"

    invoke-virtual {v1, p0, p2, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static pickValidValue([ILjava/util/List;)[I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)[I"
        }
    .end annotation

    .line 3636
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    new-array p0, v1, [I

    return-object p0

    .line 3640
    :cond_0
    new-array v2, v0, [I

    move v3, v1

    :goto_0
    if-ge v1, v0, :cond_1

    add-int/lit8 v4, v3, 0x1

    .line 3644
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aget v5, p0, v5

    aput v5, v2, v3

    add-int/lit8 v1, v1, 0x1

    move v3, v4

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method private static pickValidValue([I[I)[I
    .locals 6

    .line 3620
    invoke-static {p1}, Lcom/arcsoft/camera/module/PhotoModule;->getValidSize([I)I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    new-array p0, v1, [I

    return-object p0

    .line 3624
    :cond_0
    new-array v0, v0, [I

    .line 3626
    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    .line 3627
    aget v4, p1, v1

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    add-int/lit8 v4, v3, 0x1

    .line 3628
    aget v5, p0, v1

    aput v5, v0, v3

    move v3, v4

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static pickValidValue([Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;[I)[Ljava/lang/Object;
    .locals 6

    .line 3652
    invoke-static {p1}, Lcom/arcsoft/camera/module/PhotoModule;->getValidSize([I)I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    new-array p0, v1, [Ljava/lang/Object;

    return-object p0

    .line 3656
    :cond_0
    new-array v0, v0, [Ljava/lang/Object;

    .line 3658
    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    .line 3659
    aget v4, p1, v1

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    add-int/lit8 v4, v3, 0x1

    .line 3660
    aget-object v5, p0, v1

    aput-object v5, v0, v3

    move v3, v4

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private resetFlashOff()V
    .locals 3

    .line 3331
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3332
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3333
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    .line 3334
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 3336
    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_flashmode_key"

    .line 3334
    invoke-virtual {v0, p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private resetZoomValue()V
    .locals 1

    .line 3898
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getZoomValue()F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mZoomValue:F

    return-void
.end method

.method private setAutoExposureLockIfSupported()V
    .locals 1

    .line 2878
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAeLockSupported:Z

    if-eqz v0, :cond_0

    .line 2879
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAeAwbLock()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setAutoExposureLock(Z)V

    :cond_0
    return-void
.end method

.method private setCameraParamWhenIdle(I)V
    .locals 3

    .line 3450
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mUpdateSet:I

    or-int/2addr p1, v0

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mUpdateSet:I

    .line 3451
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 3452
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraIdle()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3453
    iget p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mUpdateSet:I

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraParam(I)V

    .line 3454
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCameraSceneMode()V

    .line 3455
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mUpdateSet:I

    goto :goto_0

    .line 3457
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_2

    .line 3458
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 3462
    :cond_1
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mUpdateSet:I

    :cond_2
    :goto_0
    return-void
.end method

.method private setFocusAreasIfSupported()V
    .locals 1

    .line 2891
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusAreaSupported:Z

    if-eqz v0, :cond_0

    .line 2892
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getFocusAreas()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusAreas(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method private setMeteringAreasIfSupported()V
    .locals 1

    .line 2897
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMeteringAreaSupported:Z

    if-eqz v0, :cond_0

    .line 2898
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getMeteringAreas()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setMeteringAreas(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method private setUsageDataManagerParams()V
    .locals 4

    .line 1239
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1240
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_countdown_duration_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1242
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "selftime"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1243
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v2, "default_scope"

    const-string v3, "pref_camera_recordlocation_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1245
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v3, "geo"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1246
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera_touchcapture_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1248
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v3, "touch_capture"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1249
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v3, "pref_volume_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "volume_key"

    .line 1251
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1252
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v3, "pref_shutter_sound_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1254
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v3, "shutter_sound"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1255
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera_data_storage"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "save_path"

    .line 1257
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1258
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera_grid_lines"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1260
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v3, "grid_line"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1261
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    const-string v3, "pref_camera_auto_photo_preview"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 1263
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "auto_review"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1264
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_beautyshot_blur_strength_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1266
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "bokeh"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1267
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_beautyshot_eyeenlarge_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1269
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "eye"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1270
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_beautyshot_skinbright_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1272
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "brightness"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1273
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_beautyshot_skinsoften_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1275
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "soft"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1276
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v2, "pref_beautyshot_slenderface_key"

    invoke-virtual {v1, p0, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 1278
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string v1, "face"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1280
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setParams(Ljava/util/Map;)V

    return-void
.end method

.method private showFileChooser()V
    .locals 4

    .line 988
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/jpeg"

    .line 989
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    .line 990
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x0

    .line 992
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const-string v3, "Select a File to Upload"

    invoke-static {v0, v3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const v3, 0xfffff

    invoke-virtual {v2, v0, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 993
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const/high16 v2, 0x10a0000

    const v3, 0x10a0001

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/Activity;->overrideActivityTransition(III)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 995
    :catch_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const-string v0, "Please install a File Manager."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private showWholeUI()V
    .locals 2

    .line 1626
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onCaptureAlgorithmProcessing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCapturing:Z

    if-nez v0, :cond_0

    .line 1627
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 1629
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->showBottomBar()V

    .line 1630
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->showTopBar()V

    return-void
.end method

.method private showWholeUIExceptShutterButton()V
    .locals 2

    .line 1618
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onCaptureAlgorithmProcessing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCapturing:Z

    if-nez v0, :cond_0

    .line 1619
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 1621
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->showBottomBarExceptShutterBtn()V

    .line 1622
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->showTopBar()V

    return-void
.end method

.method private switchCamera()V
    .locals 2

    .line 901
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-nez v0, :cond_0

    .line 902
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->cancelCountDown()V

    .line 904
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->freezeScreenUntilPreviewReady()V

    .line 905
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->backupZoomValue(F)V

    .line 906
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->switchCamera()V

    .line 908
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->clearFaces()V

    .line 909
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showZoomBar(Z)V

    .line 910
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p0, :cond_0

    .line 911
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->removeMessages()V

    :cond_0
    return-void
.end method

.method private updateAutoFocusMoveCallback()V
    .locals 2

    .line 3350
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 3353
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-ne v0, v1, :cond_1

    .line 3354
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAutoFocusMoveCb:Ljava/lang/Object;

    check-cast p0, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setAutoFocusMoveCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V

    goto :goto_0

    .line 3356
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setAutoFocusMoveCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V

    :goto_0
    return-void
.end method

.method private updateCameraParametersPreference()V
    .locals 1

    .line 2935
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 2939
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setAutoExposureLockIfSupported()V

    .line 2940
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setAutoWhiteBalanceLockIfSupported()V

    .line 2941
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setFocusAreasIfSupported()V

    .line 2942
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setMeteringAreasIfSupported()V

    .line 2943
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFocusMode()V

    .line 2944
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersPictureQuality()V

    .line 2946
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersExposureCompensation()V

    .line 2948
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersSceneMode()V

    .line 2950
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mContinuousFocusSupported:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_AUTO_FOCUS_MOVE_CALLBACK:Z

    if-eqz v0, :cond_1

    .line 2951
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateAutoFocusMoveCallback()V

    .line 2954
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersExposureTime()V

    .line 2955
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersISO()V

    .line 2956
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFocusDistance()V

    return-void
.end method

.method private updateCameraSceneMode()V
    .locals 2

    .line 1442
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->NO_SCENE_MODE:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eq v0, v1, :cond_0

    .line 1445
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFlashMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 1446
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v1

    .line 1445
    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->overrideCameraSettings(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    :cond_0
    return-void
.end method

.method private updateFlipPreference()V
    .locals 4

    .line 1936
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    if-eqz v0, :cond_3

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FLIP:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1937
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 1938
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirror:Z

    const-string v2, "pref_camera_filp_key"

    if-nez v1, :cond_0

    .line 1939
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v1, "off"

    invoke-virtual {v0, p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1941
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    .line 1943
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v1, "flip-h"

    invoke-virtual {v0, p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1945
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v1, "flip-v"

    invoke-virtual {v0, p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private updateParametersAntibanding()V
    .locals 4

    .line 3341
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3342
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_anti_flicker_key"

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->antibandingFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object v0

    .line 3343
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3344
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setAntibanding(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)V

    :cond_0
    return-void
.end method

.method private updateParametersColorEffect()V
    .locals 4

    .line 3279
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3281
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 3282
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 3284
    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_color_effect_key"

    .line 3283
    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3282
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->colorEffectFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object v0

    .line 3286
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3287
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setColorEffect(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)V

    :cond_0
    return-void
.end method

.method private updateParametersExposureCompensation()V
    .locals 3

    .line 3126
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->EXPOSURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3129
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3131
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_exposure_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getIntegerWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 3132
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxExposureCompensationFunc()I

    move-result v1

    .line 3133
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMinExposureCompensationFunc()I

    move-result v2

    if-lt v0, v2, :cond_1

    if-gt v0, v1, :cond_1

    .line 3135
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setExposureCompensationIndex(I)V

    goto :goto_0

    .line 3137
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid exposure range: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private updateParametersJpegThumbnailSize()V
    .locals 5

    .line 3055
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    .line 3056
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "attempting to set jpeg thumbnail size without camera device"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 3060
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedJpegThumbnailSizes()Ljava/util/List;

    move-result-object v0

    .line 3061
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3062
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "do not support jpeg thumbnail size."

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 3066
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 3067
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "pref_camera_picturesize_front_key"

    goto :goto_0

    :cond_2
    const-string v2, "pref_camera_picturesize_back_key"

    :goto_0
    const-string v3, "default_scope"

    .line 3068
    invoke-virtual {v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 3069
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    const-string v1, "4:3"

    .line 3071
    :cond_4
    sget-object v2, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateParametersJpegThumbnailSize, strPictureSize: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz v1, :cond_5

    .line 3072
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-gtz v3, :cond_6

    .line 3073
    :cond_5
    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedPhotoSizes()Ljava/util/List;

    move-result-object v3

    .line 3074
    invoke-static {v3, v1}, Lcom/arcsoft/camera/settings/SettingsUtil;->findLargestSizeIndexOfCertainRatio(Ljava/util/List;Ljava/lang/String;)I

    move-result v1

    .line 3075
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera2/portability/Size;

    .line 3076
    invoke-static {v1}, Lcom/arcsoft/camera/settings/SettingsUtil;->size2RatioString(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v1

    .line 3079
    :cond_6
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->ratioString2RatioDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/arcsoft/camera/utils/CameraUtils;->getJpegThumbnailSize(Ljava/util/List;D)Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 3081
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateParametersJpegThumbnailSize, JpegThumbSize: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 3082
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setExifThumbnailSize(Lcom/arcsoft/camera2/portability/Size;)V

    :cond_7
    return-void
.end method

.method private updateParametersPictureQuality()V
    .locals 2

    .line 3087
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/media/CameraProfile;->getJpegEncodingQualityParameter(II)I

    move-result v0

    .line 3088
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPhotoJpegCompressionQuality(I)V

    return-void
.end method

.method private updateParametersSceneMode()V
    .locals 4

    .line 3144
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    if-nez v0, :cond_0

    goto :goto_1

    .line 3147
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v0

    .line 3148
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 3150
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_scenemode_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->sceneModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    .line 3151
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3152
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eq v0, v1, :cond_2

    .line 3153
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setSceneMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)V

    .line 3154
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    .line 3156
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCapabilitiesForScene()V

    goto :goto_0

    .line 3159
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-nez v0, :cond_2

    .line 3161
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    .line 3165
    :cond_2
    :goto_0
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-ne v0, v1, :cond_3

    .line 3168
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFlashMode()V

    .line 3170
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFocusMode()V

    .line 3172
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersWhiteBalance()V

    goto :goto_1

    .line 3175
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/FocusOverlayManager;->overrideFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private updateParametersWhiteBalance()V
    .locals 4

    .line 3266
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3268
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 3269
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 3271
    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_white_balance_key"

    .line 3270
    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3269
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->whiteBalanceFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object v0

    .line 3273
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3274
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setWhiteBalance(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)V

    :cond_0
    return-void
.end method

.method private updateParametersWidthZoom()V
    .locals 3

    .line 3325
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_front_angle_default"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    .line 3326
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mWideZoomValue:F

    :goto_0
    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mZoomValue:F

    .line 3327
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCameraParametersZoom()V

    return-void
.end method

.method private volumeFocusKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 2235
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isInIntentReview()Z

    move-result v0

    .line 2236
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    if-nez v0, :cond_5

    const/16 v0, 0x50

    if-eq p1, v0, :cond_0

    .line 2238
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/module/PhotoModule;->volumeKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 2240
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p2

    const-string v0, "pref_camera_countdown_duration_key"

    invoke-virtual {p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_1

    .line 2241
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result p1

    if-nez p1, :cond_1

    return p2

    .line 2244
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2245
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onTimerCancleClick()V

    .line 2246
    iput-boolean p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCancelCountdownByHalfPress:Z

    .line 2247
    iput-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCapturing:Z

    .line 2249
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->ifNeedCountdown()Z

    move-result p1

    if-nez p1, :cond_3

    .line 2250
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->hideWholeUI()V

    .line 2251
    :cond_3
    iget p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    if-nez p1, :cond_4

    .line 2252
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/app/CameraAppUI;->enableFocusUI(Z)V

    .line 2253
    iput-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->focusKeyDown:Z

    .line 2254
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/PhotoUI;->getPreviewRect()Landroid/graphics/Rect;

    move-result-object p1

    .line 2255
    iget v0, p1, Landroid/graphics/Rect;->left:I

    iget v1, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    iget v1, p1, Landroid/graphics/Rect;->top:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p1

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->doFocus(II)V

    goto :goto_0

    .line 2258
    :cond_4
    iput-boolean p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->focusKeyDown:Z

    :goto_0
    return p2

    :cond_5
    return v2
.end method

.method private volumeKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 4

    .line 2266
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_volume_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2267
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1001d3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2268
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1001cf

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2269
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 2270
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p2

    if-nez p2, :cond_0

    .line 2271
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->volumeKeyZoom(I)V

    :cond_0
    return v3

    .line 2273
    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2274
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->hideWholeUI()V

    return v3

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private volumeKeyUp()Z
    .locals 4

    .line 2323
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isInIntentReview()Z

    move-result v0

    .line 2324
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    if-eqz v1, :cond_2

    if-nez v0, :cond_2

    .line 2325
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_volume_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2326
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1001cf

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2327
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1001d3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2328
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 2329
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->showWholeUI()V

    .line 2330
    iput-boolean v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mVolumeButtonClickedFlag:Z

    .line 2331
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v0

    const-string v1, "VOLUME_KEY"

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setCaptureTrigger(Ljava/lang/String;)V

    .line 2332
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkForShutterClick()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2333
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideShutterBtn()V

    .line 2335
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    return v3

    .line 2337
    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v3

    :cond_2
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public autoFocus()V
    .locals 3

    .line 1960
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 1963
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Starting auto focus"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1964
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusStartTime:J

    .line 1965
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAutoFocusCb:Lcom/arcsoft/camera/module/PhotoModule$AutoFocusCb;

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->autoFocus(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V

    const/4 v0, 0x2

    .line 1966
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    return-void
.end method

.method protected autoFocusBeforeCapture()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method protected autoFocusFinished()V
    .locals 3

    .line 1323
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    if-eqz v0, :cond_1

    .line 1326
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    if-nez v0, :cond_0

    .line 1327
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f1000e2

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/OnScreenHint;->makeText(Landroid/app/Activity;Ljava/lang/CharSequence;)Lcom/arcsoft/camera/OnScreenHint;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    .line 1329
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    invoke-virtual {v0}, Lcom/arcsoft/camera/OnScreenHint;->show()V

    const/4 v0, 0x1

    .line 1330
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    .line 1331
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isSupportHDR()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1332
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x5

    iget-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/PhotoUI;->showIndicator(IZ)V

    :cond_1
    const/4 v0, 0x0

    .line 1335
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    return-void
.end method

.method public cancelAutoFocus()V
    .locals 1

    .line 1971
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 1974
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz v0, :cond_1

    .line 1975
    invoke-virtual {v0}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    const/4 v0, 0x0

    .line 1976
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    .line 1978
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->cancelAutoFocus()V

    const/4 v0, 0x1

    .line 1979
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    const/4 v0, 0x4

    .line 1980
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraParam(I)V

    return-void
.end method

.method public capture()Z
    .locals 5

    .line 1397
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_0

    goto/16 :goto_2

    .line 1400
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCaptureStartTime:J

    const-wide/16 v2, 0x0

    .line 1402
    iput-wide v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPostViewPictureCbTime:J

    const/4 v0, 0x0

    .line 1404
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCompareOrgImage:Ljava/lang/String;

    .line 1405
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCompareResImage:Ljava/lang/String;

    .line 1407
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v2

    const-string v3, "default_scope"

    const-string v4, "pref_camera_recordlocation_key"

    invoke-virtual {v2, v3, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1409
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/arcsoft/camera/app/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v2

    .line 1410
    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-static {v3, v2}, Lcom/arcsoft/camera/utils/CameraUtils;->setGPSParam(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/location/Location;)V

    goto :goto_0

    .line 1412
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->clearGpsData()V

    .line 1414
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    .line 1416
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->isAutoRotateScreenEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayRotation:I

    goto :goto_1

    :cond_2
    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mOrientation:I

    .line 1417
    :goto_1
    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v3

    iget v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    invoke-interface {v3, v4}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v3

    .line 1418
    invoke-virtual {v3, v2}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getJpegOrientation(I)I

    move-result v2

    iput v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mJpegRotation:I

    .line 1419
    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setJpegOrientation(I)V

    .line 1420
    sget-object v2, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mJpegRotation: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mJpegRotation:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1422
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz v2, :cond_3

    .line 1423
    invoke-virtual {v2}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    .line 1424
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v2}, Lcom/arcsoft/camera/PhotoUI;->hideSecondLevelIndicator()V

    .line 1425
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    .line 1426
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    :cond_3
    const/4 v0, 0x3

    .line 1431
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    .line 1432
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->setGalleryClickEnabled(Z)V

    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_2
    return v1
.end method

.method public captureReturnShowUI()V
    .locals 3

    const/4 v0, 0x0

    .line 3886
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCapturing:Z

    .line 3887
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCaptureProcessing:Z

    .line 3888
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 3889
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->enableFocusUI(Z)V

    .line 3890
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 3891
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->hideOrShowFaceView(Z)V

    .line 3892
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 3893
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    return-void
.end method

.method protected checkPreviewPreconditions()Z
    .locals 2

    .line 2417
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 2421
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_1

    .line 2422
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "startPreview: camera device not ready yet."

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    .line 2426
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-nez v0, :cond_2

    .line 2428
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "startPreview: surfaceTexture is not ready."

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    .line 2432
    :cond_2
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraPreviewParamsReady:Z

    if-nez p0, :cond_3

    .line 2433
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "startPreview: parameters for preview is not ready."

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method protected checkSize(Lcom/arcsoft/camera2/portability/Size;Lcom/arcsoft/camera2/portability/Size;)Z
    .locals 1

    if-eqz p2, :cond_1

    if-eqz p1, :cond_0

    .line 3877
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    if-ne p0, v0, :cond_0

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p0

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    if-eq p0, p1, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected converFaceForCapture(I)Lcom/arcsoft/camera/engine/def/MFaceResult;
    .locals 4

    .line 3907
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    if-lez v0, :cond_1

    .line 3908
    new-instance v0, Lcom/arcsoft/camera/engine/def/MFaceResult;

    invoke-direct {v0}, Lcom/arcsoft/camera/engine/def/MFaceResult;-><init>()V

    .line 3909
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    iput v1, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    .line 3910
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    new-array v1, v1, [Landroid/graphics/Rect;

    iput-object v1, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    .line 3911
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->featureType:[I

    .line 3912
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    .line 3913
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    new-array v1, v1, [I

    iput-object v1, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    const/high16 v1, 0x3f800000    # 1.0f

    int-to-float p1, p1

    mul-float/2addr p1, v1

    .line 3914
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    const/4 v1, 0x0

    .line 3915
    :goto_0
    iget v2, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-ge v1, v2, :cond_0

    .line 3916
    iget-object v2, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    aput-object v3, v2, v1

    .line 3917
    iget-object v2, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v3, v3, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v3, v3, v1

    iget v3, v3, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 3918
    iget-object v2, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v3, v3, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v3, v3, v1

    iget v3, v3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 3919
    iget-object v2, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v3, v3, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v3, v3, v1

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->right:I

    .line 3920
    iget-object v2, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v3, v3, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v3, v3, v1

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    mul-float/2addr v3, p1

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    .line 3921
    iget-object v2, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v3, v3, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    aget v3, v3, v1

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method protected countdownBeforeCapture()Z
    .locals 3

    .line 1687
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_countdown_duration_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 1692
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v2, v0}, Lcom/arcsoft/camera/PhotoUI;->startCountdown(I)V

    .line 1693
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->showTimerCancleBtn()V

    :cond_1
    return v1
.end method

.method protected cropJpegDataToAspectRatio(Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;)Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;
    .locals 5

    .line 1345
    iget-object p0, p1, Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;->jpgData:[B

    .line 1346
    iget-object v0, p1, Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;->exifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

    .line 1347
    iget v1, p1, Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;->fTargetAspectRatio:F

    .line 1349
    array-length v2, p0

    const/4 v3, 0x0

    invoke-static {p0, v3, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1350
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 1351
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-gt v2, v3, :cond_0

    int-to-float v4, v3

    div-float/2addr v4, v1

    float-to-int v1, v4

    move v4, v3

    goto :goto_0

    :cond_0
    int-to-float v4, v2

    div-float/2addr v4, v1

    float-to-int v1, v4

    move v4, v1

    move v1, v2

    :goto_0
    sub-int/2addr v2, v1

    .line 1361
    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v3, v4

    .line 1362
    div-int/lit8 v3, v3, 0x2

    if-ltz v2, :cond_1

    if-ltz v3, :cond_1

    .line 1365
    invoke-static {p0, v2, v3, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1366
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PIXEL_X_DIMENSION:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTagValue(ILjava/lang/Object;)Z

    .line 1367
    sget v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PIXEL_Y_DIMENSION:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->setTagValue(ILjava/lang/Object;)Z

    .line 1369
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1370
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x5a

    invoke-virtual {p0, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 1371
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    iput-object p0, p1, Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;->jpgData:[B

    :cond_1
    return-object p1
.end method

.method protected doFaceFocus(II)V
    .locals 1

    .line 2100
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz v0, :cond_1

    .line 2101
    invoke-virtual {v0}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    .line 2102
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    if-eqz v0, :cond_0

    .line 2103
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->initExposure()V

    :cond_0
    const/4 v0, 0x0

    .line 2105
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    :cond_1
    const/4 v0, 0x0

    .line 2107
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    .line 2108
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    .line 2109
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p0, :cond_2

    .line 2110
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->onFaceFocus(II)V

    :cond_2
    return-void
.end method

.method protected doFocus(II)V
    .locals 1

    .line 2083
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsDrawscreen:Z

    if-nez v0, :cond_0

    return-void

    .line 2086
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz v0, :cond_2

    .line 2087
    invoke-virtual {v0}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    .line 2088
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    if-eqz v0, :cond_1

    .line 2089
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->initExposure()V

    :cond_1
    const/4 v0, 0x0

    .line 2091
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    :cond_2
    const/4 v0, 0x0

    .line 2093
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    .line 2094
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    .line 2095
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p0, :cond_3

    .line 2096
    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onSingleTapUp(IIZ)V

    :cond_3
    return-void
.end method

.method protected doLockFocus(II)V
    .locals 1

    .line 2114
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz v0, :cond_0

    .line 2115
    invoke-virtual {v0}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    const/4 v0, 0x0

    .line 2116
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    const/4 v0, 0x0

    .line 2117
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    :cond_0
    const/4 v0, 0x1

    .line 2119
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbLock3A:Z

    .line 2120
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p0, :cond_1

    .line 2121
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->onLongPress(II)V

    :cond_1
    return-void
.end method

.method protected doLongPress()Z
    .locals 3

    .line 2141
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 2142
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    return v1

    .line 2145
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->isIndicatorSecondLevel()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2146
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->hideSecondLevelIndicator()V

    .line 2147
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    return p0

    .line 2150
    :cond_1
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusAreaSupported:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMeteringAreaSupported:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAeLockSupported:Z

    if-nez v0, :cond_2

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAwbLockSupported:Z

    if-nez p0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method protected doSingleTap()Z
    .locals 3

    .line 2125
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 2126
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    return v1

    .line 2129
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->isIndicatorSecondLevel()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2130
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->hideSecondLevelIndicator()V

    .line 2131
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsLockAE:Z

    return p0

    .line 2134
    :cond_1
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusAreaSupported:Z

    if-nez v0, :cond_2

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMeteringAreaSupported:Z

    if-nez p0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method public enablePreviewCallback(ZLcom/arcsoft/camera/module/PreviewCallBack;)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 3978
    :goto_0
    iput-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    return-void
.end method

.method protected enableZoom(Z)V
    .locals 0

    .line 3699
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz p0, :cond_0

    .line 3700
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->enableZoom(Z)V

    :cond_0
    return-void
.end method

.method protected focusAndCapture()V
    .locals 2

    .line 1699
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->hideOrShowFaceView(Z)V

    .line 1700
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->isFocusingSnapOnFinish()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1701
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSnapshotOnIdle:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1704
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSnapshotOnIdle:Z

    .line 1705
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->autoFocusBeforeCapture()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1706
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    if-nez v0, :cond_1

    .line 1707
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->enableFocusUI(Z)V

    .line 1709
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/FocusOverlayManager;->focusAndCapture(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    goto :goto_0

    .line 1711
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->capture()V

    :goto_0
    return-void
.end method

.method public getCameraHorizontalViewAngle()F
    .locals 0

    .line 3572
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 3575
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getHorizontalViewAngle()F

    move-result p0

    return p0
.end method

.method public getCameraState()I
    .locals 0

    .line 3514
    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    return p0
.end method

.method public getCameraVerticalViewAngle()F
    .locals 0

    .line 3579
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 3582
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getVerticalViewAngle()F

    move-result p0

    return p0
.end method

.method public getCurrentSavePath()Ljava/lang/String;
    .locals 0

    .line 2185
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCurrentSaveFile:Ljava/lang/String;

    return-object p0
.end method

.method public getDataFormatInModule()I
    .locals 0

    const/16 p0, 0x100

    return p0
.end method

.method public getFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
    .locals 0

    .line 3881
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p0

    return-object p0
.end method

.method public getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;
    .locals 2

    .line 1001
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-direct {v0, v1, p0}, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;-><init>(Lcom/arcsoft/camera/app/CameraProvider;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method protected getImageSizeFromJpeg(Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera2/portability/Size;
    .locals 2

    .line 1161
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getLoadFileType()Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    move-result-object v0

    .line 1162
    sget-object v1, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NONE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    if-eq v0, v1, :cond_0

    .line 1163
    iget p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mWidth:I

    .line 1164
    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mHeight:I

    goto :goto_0

    .line 1166
    :cond_0
    invoke-static {p1}, Lcom/arcsoft/camera/Exif;->getOrientation(Lcom/arcsoft/camera/exif/ExifInterface;)I

    move-result p1

    .line 1167
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    .line 1168
    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mJpegRotation:I

    add-int/2addr p0, p1

    rem-int/lit16 p0, p0, 0xb4

    if-nez p0, :cond_1

    .line 1169
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    .line 1170
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    goto :goto_0

    .line 1172
    :cond_1
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    .line 1173
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p0

    .line 1176
    :goto_0
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v0, p1, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    return-object v0
.end method

.method protected getMirrorOrientation(I)I
    .locals 2

    const/16 p0, 0x10e

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_2

    const/16 v1, 0xb4

    if-eq p1, v1, :cond_1

    if-eq p1, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v0

    :cond_1
    return v1

    :cond_2
    return p0
.end method

.method protected getPreviewProcessHandler()Landroid/os/Handler;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method protected getPreviewRatioString(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;
    .locals 3

    .line 3037
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p0, v0

    .line 3038
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v1, p0

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 p0, 0x2

    const/4 v1, 0x1

    .line 3039
    invoke-virtual {v0, p0, v1}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->floatValue()F

    move-result p0

    const v0, 0x3faa3d71    # 1.33f

    sub-float v0, p0, v0

    .line 3041
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const-string v2, "4:3"

    if-gtz v0, :cond_0

    return-object v2

    :cond_0
    const v0, 0x3fe28f5c    # 1.77f

    sub-float v0, p0, v0

    .line 3043
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    const-string p0, "16:9"

    return-object p0

    .line 3045
    :cond_1
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    if-ne v0, p1, :cond_2

    const-string p0, "1:1"

    return-object p0

    :cond_2
    const p1, 0x40151eb8    # 2.33f

    sub-float/2addr p0, p1

    .line 3047
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpg-float p0, p0, v1

    if-gtz p0, :cond_3

    const-string p0, "21:9"

    return-object p0

    :cond_3
    return-object v2
.end method

.method protected getProperPreviewSize(Ljava/util/List;II)Lcom/arcsoft/camera2/portability/Size;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;II)",
            "Lcom/arcsoft/camera2/portability/Size;"
        }
    .end annotation

    int-to-double v0, p2

    int-to-double v2, p3

    div-double/2addr v0, v2

    .line 2738
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {p0, p1, v0, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->getOptimalPreviewSize(Landroid/content/Context;Ljava/util/List;D)Lcom/arcsoft/camera2/portability/Size;

    move-result-object p0

    .line 2739
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    const/16 v1, 0x500

    const/16 v2, 0x2d0

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    .line 2751
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera2/portability/Size;

    .line 2752
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    if-ne v1, v2, :cond_0

    .line 2753
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    mul-int/2addr v1, p3

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v3

    mul-int/2addr v3, p2

    if-ne v1, v3, :cond_0

    return-object v0

    :cond_1
    return-object p0
.end method

.method public getResultFilePath()Ljava/lang/String;
    .locals 0

    .line 2193
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResultFilePath:Ljava/lang/String;

    return-object p0
.end method

.method public getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;
    .locals 2

    .line 1006
    new-instance v0, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    invoke-direct {v0}, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;-><init>()V

    .line 1007
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mBottomBarTouchCallback:Landroid/view/View$OnTouchListener;

    iput-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;->bottomBarTouchCallback:Landroid/view/View$OnTouchListener;

    .line 1008
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mBottomBarClickCallback:Landroid/view/View$OnClickListener;

    iput-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;->bottomBarClickCallback:Landroid/view/View$OnClickListener;

    .line 1009
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTopBarCallback:Landroid/view/View$OnClickListener;

    iput-object p0, v0, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;->topBarCallback:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method public hardResetSettings(Lcom/arcsoft/camera/settings/SettingsManager;)V
    .locals 0

    return-void
.end method

.method public ifNeedCountdown()Z
    .locals 2

    .line 4096
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v1, "pref_camera_countdown_duration_key"

    invoke-virtual {v0, p0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public init()V
    .locals 3

    .line 786
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    .line 787
    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mContentResolver:Landroid/content/ContentResolver;

    .line 788
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    const-string v2, "com.sonyericsson.android.camera.extra.WIDE_ZOOM_TARGET_RATIO"

    .line 790
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mWideZoomValue:F

    .line 793
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    .line 794
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI;->setOnPageStateChangeListener(Lcom/arcsoft/camera/module/PageStateChangeListener;)V

    .line 796
    new-instance v0, Lcom/arcsoft/camera/PhotoUI;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraModuleLayoutRoot()Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lcom/arcsoft/camera/PhotoUI;-><init>(Lcom/arcsoft/camera/app/AppController;Lcom/arcsoft/camera/PhotoController;Landroid/widget/FrameLayout;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    .line 797
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->setCameraPreviewStatusListener(Lcom/arcsoft/camera/ui/PreviewStatusListener;)V

    .line 799
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    .line 800
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/PhotoUI;->setCountdownFinishedListener(Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;)V

    .line 802
    new-instance v0, Lcom/arcsoft/camera/facial/FacialAdaptor;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

    invoke-direct {v0, v1, p0}, Lcom/arcsoft/camera/facial/FacialAdaptor;-><init>(Lcom/arcsoft/camera/engine/def/MAreaMatrix;Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    .line 803
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_touchcapture_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCap:Z

    .line 804
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v2, "pref_camera_auto_photo_preview"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbAutoPhotoView:Z

    .line 805
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[fourTag] init, mTouchCap = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCap:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 806
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDefaultDisplaySize(Landroid/content/Context;)Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->displaySize:Lcom/arcsoft/camera/utils/Size;

    return-void
.end method

.method protected isCameraFrontFacing()Z
    .locals 1

    .line 1776
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isFrontCamera()Z

    move-result p0

    return p0
.end method

.method public isCameraIdle()Z
    .locals 2

    .line 3468
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    if-nez v0, :cond_1

    return v1

    .line 3472
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->isFocusCompleted()Z

    move-result v0

    if-eqz v0, :cond_2

    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method protected isEnableFaceAE()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isImageCaptureIntent()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected isNeedDrawFace()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method protected isSupportHDR()Z
    .locals 1

    .line 1095
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMinExposureCompensationFunc()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxExposureCompensationFunc()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected isSupportVsign()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected makeupExif(Lcom/arcsoft/camera/exif/ExifInterface;)V
    .locals 9

    if-nez p1, :cond_0

    return-void

    .line 4009
    :cond_0
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MODEL:I

    invoke-static {}, Lcom/arcsoft/camera/utils/ApiHelper;->getDeviceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4010
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4013
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MAKE:I

    invoke-static {}, Lcom/arcsoft/camera/utils/ApiHelper;->getManufacturer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4014
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4017
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FLASH:I

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4018
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4020
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_WHITE_BALANCE:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4021
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4023
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_LENGTH:I

    sget-object v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_FOCAL_LENGTH:Lcom/arcsoft/camera/exif/Rational;

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4024
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4026
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_APERTURE_VALUE:I

    sget-object v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_APERTURE:Lcom/arcsoft/camera/exif/Rational;

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4027
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4028
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_F_NUMBER:I

    sget-object v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_APERTURE:Lcom/arcsoft/camera/exif/Rational;

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4029
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4031
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    .line 4032
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME_ORIGINAL:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->addDateTimeStampTag(IJLjava/util/TimeZone;)Z

    .line 4035
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifISO:I

    if-eqz v0, :cond_1

    .line 4036
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ISO_SPEED_RATINGS:I

    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifISO:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4037
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4041
    :cond_1
    iget-wide v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifExpouseTime:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-eqz v2, :cond_2

    const-wide/32 v2, 0x3b9aca00

    .line 4042
    div-long/2addr v2, v0

    .line 4043
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "makeupExif : expouse time "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 4044
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_TIME:I

    new-instance v1, Lcom/arcsoft/camera/exif/Rational;

    const-wide/16 v4, 0x1

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 4045
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4049
    :cond_2
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mJpegRotation:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->getMirrorOrientation(I)I

    move-result v0

    .line 4050
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbCaptureMirror:Z

    if-eqz v1, :cond_3

    .line 4051
    sget v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ORIENTATION:I

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getOrientationValueForRotation(I)S

    move-result v2

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v1

    .line 4052
    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_0

    .line 4054
    :cond_3
    sget v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ORIENTATION:I

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mJpegRotation:I

    invoke-static {v2}, Lcom/arcsoft/camera/exif/ExifInterface;->getOrientationValueForRotation(I)S

    move-result v2

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v1

    .line 4055
    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 4057
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5

    .line 4058
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 4059
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mbCaptureMirror:Z

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mJpegRotation:I

    :goto_1
    rsub-int v0, v0, 0x168

    int-to-float v0, v0

    invoke-virtual {v7, v0}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 4060
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v8, 0x1

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    .line 4061
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setCompressedThumb(Landroid/graphics/Bitmap;)Z

    :cond_5
    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 10

    const v0, 0xfffff

    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    .line 3707
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 3708
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/arcsoft/camera/utils/JUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "."

    .line 3709
    invoke-virtual {p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p3

    const-string v0, "_"

    .line 3710
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    .line 3711
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v4, p3, 0x1

    .line 3712
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    add-int/2addr v3, v5

    .line 3713
    invoke-virtual {p1, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 3714
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/2addr v1, v5

    .line 3715
    invoke-virtual {p1, v1, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    const-string/jumbo v1, "x"

    .line 3716
    invoke-virtual {p3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 3717
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFilePath:Ljava/lang/String;

    .line 3718
    aget-object p1, v1, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mWidth:I

    .line 3719
    aget-object p1, v1, v5

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mHeight:I

    .line 3720
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 3722
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3723
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getLoadFileType()Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    move-result-object v2

    .line 3724
    invoke-direct {p0, v2}, Lcom/arcsoft/camera/module/PhotoModule;->getFileCount(Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;)I

    move-result v2

    move v6, p1

    :goto_0
    add-int v7, p1, v2

    if-ge v6, v7, :cond_1

    .line 3727
    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    .line 3728
    new-instance v8, Ljava/io/File;

    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3729
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    .line 3731
    :cond_0
    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3733
    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v2, :cond_2

    .line 3734
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFileDataList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 3735
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/arcsoft/camera/module/PhotoModule$16;

    invoke-direct {p2, p0, v1}, Lcom/arcsoft/camera/module/PhotoModule$16;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Ljava/util/List;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3749
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_2

    .line 3751
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const-string p1, "Not enough file to process."

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_2
    return-void
.end method

.method public onBackPressed()Z
    .locals 2

    .line 2170
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2171
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 2172
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 2173
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 2174
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->cancelCountDown()V

    return v1

    .line 2177
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->onBackPressed()Z

    move-result p0

    return p0
.end method

.method public onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 4

    .line 1490
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onCameraAvailable"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1491
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1495
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resetZoomValue()V

    .line 1497
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentCameraId()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    .line 1499
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1501
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    invoke-virtual {v1, p1, v0, v2}, Lcom/arcsoft/camera/facial/FacialAdaptor;->setCamera(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;ILandroid/os/Handler;)V

    .line 1502
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->setMirror(Z)V

    .line 1505
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 1506
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 1507
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->initCapabilities(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 1509
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->initializeFocusManager()V

    .line 1511
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 1513
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-static {v0, v1, v2, v3}, Lcom/arcsoft/camera/settings/Keys;->setDefaults(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;Lcom/arcsoft/camera2/portability/CameraSettings;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 1515
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    const/4 v3, 0x1

    if-eq v1, v2, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsNeedApplyMoreTimeForScene:Z

    .line 1517
    iput-boolean v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraPreviewParamsReady:Z

    .line 1519
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->startPreview()V

    .line 1521
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->openCameraCommon()V

    .line 1523
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    .line 1524
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz p0, :cond_2

    .line 1525
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->initIndicators(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public onCaptureAlgorithmProcessing()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onCloseCamera()V
    .locals 3

    .line 1531
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1532
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    .line 1533
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setZoomChangeListener(Landroid/hardware/Camera$OnZoomChangeListener;)V

    .line 1534
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1, v2, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V

    .line 1535
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->stopFaceDetection()V

    .line 1537
    iput-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 1538
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    .line 1539
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v1}, Lcom/arcsoft/camera/FocusOverlayManager;->onCameraReleased()V

    .line 1540
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    .line 1541
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCloseCamera set mIsFaceDetectionStarted "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onCountDownFinished()V
    .locals 2

    .line 1726
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 1728
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v0

    const-string v1, "SELF_TIMER"

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setCaptureTrigger(Ljava/lang/String;)V

    .line 1729
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->focusAndCapture()V

    .line 1730
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/BottomBar;->captureHideTimerCancelBtn()V

    .line 1731
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    return-void
.end method

.method public onFaceResultCallback(Lcom/arcsoft/camera/engine/def/MFaceResult;)V
    .locals 8

    .line 3930
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 3931
    iget p1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    .line 3932
    sget-boolean p1, Lcom/arcsoft/camera/facial/FacialAdaptor;->mbSupportHardWareFacial:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    if-eqz p1, :cond_1

    move p1, v0

    .line 3933
    :goto_1
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget v1, v1, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-ge p1, v1, :cond_1

    .line 3934
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v1, v1, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceOrientation:I

    aput v2, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 3938
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isNeedDrawFace()Z

    move-result p1

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceFrameCount:I

    rem-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_2

    .line 3939
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/PhotoUI;->setFaceResult(Lcom/arcsoft/camera/engine/def/MFaceResult;)V

    .line 3942
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isEnableFaceAE()Z

    move-result p1

    if-eqz p1, :cond_4

    iget p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceCount:I

    if-lez p1, :cond_4

    iget p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceFrameCount:I

    rem-int/lit8 p1, p1, 0xa

    if-nez p1, :cond_4

    .line 3943
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object p1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v1, p1, v0

    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    .line 3945
    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceWidth()I

    move-result v2

    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    .line 3946
    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceHeight()I

    move-result v3

    iget v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    iget v5, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    iget v6, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    iget-boolean v7, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirror:Z

    .line 3943
    invoke-static/range {v1 .. v7}, Lcom/arcsoft/camera/ArcSoftFaceAEManager;->getSimulatePoint(Landroid/graphics/Rect;IIIIIZ)Landroid/graphics/Point;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 3954
    iget v1, p1, Landroid/graphics/Point;->x:I

    .line 3955
    iget p1, p1, Landroid/graphics/Point;->y:I

    .line 3956
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->focusKeyDown:Z

    if-eqz v2, :cond_3

    .line 3957
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->focusKeyDown:Z

    .line 3958
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v2, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->enableFocusUI(Z)V

    .line 3959
    invoke-virtual {p0, v1, p1}, Lcom/arcsoft/camera/module/PhotoModule;->doFaceFocus(II)V

    .line 3961
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    new-instance v0, Lcom/arcsoft/camera/module/PhotoModule$17;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/module/PhotoModule$17;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3973
    :cond_4
    iget p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceFrameCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceFrameCount:I

    return-void
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)V
    .locals 0

    return-void
.end method

.method protected onImageSaved(Landroid/net/Uri;)V
    .locals 3

    .line 324
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onImageSaved :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 325
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lcom/arcsoft/camera/app/AppController;->notifyNewMedia(ZLandroid/net/Uri;)V

    .line 326
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/PhotoModule$1;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 335
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getLoadFileType()Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    move-result-object v0

    .line 336
    sget-object v1, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NONE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    if-eq v0, v1, :cond_0

    .line 337
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$2;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$2;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Landroid/net/Uri;)V

    const-wide/16 p0, 0x64

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onIntentCaptureCancelled()V
    .locals 0

    return-void
.end method

.method public onIntentCaptureDone()V
    .locals 0

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 7

    .line 2198
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_volume_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2199
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1001d2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2200
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_0

    .line 2202
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    xor-int/2addr p0, v3

    return p0

    .line 2204
    :cond_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsDrawscreen:Z

    if-nez v1, :cond_1

    return v3

    .line 2206
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v1

    const/16 v2, 0x18

    const/16 v4, 0x19

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    if-eq p1, v4, :cond_2

    if-ne p1, v2, :cond_3

    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    .line 2208
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v6, 0x7f1001cf

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2209
    :cond_3
    iput-boolean v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->bKeydownReturn:Z

    .line 2210
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, v5}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    return v3

    .line 2213
    :cond_4
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onKeyDown : "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 v0, 0x1b

    if-ne p1, v0, :cond_6

    .line 2216
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFirstTimeInited:Z

    if-eqz p1, :cond_a

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_a

    .line 2217
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p1

    const-string p2, "CAMERA_KEY"

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setCaptureTrigger(Ljava/lang/String;)V

    .line 2218
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkForShutterClick()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2219
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->hideShutterBtn()V

    .line 2221
    :cond_5
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    goto :goto_0

    :cond_6
    const/16 v0, 0x17

    if-ne p1, v0, :cond_7

    goto :goto_0

    :cond_7
    if-eq p1, v4, :cond_b

    if-eq p1, v2, :cond_b

    const/16 v0, 0x50

    if-ne p1, v0, :cond_8

    goto :goto_1

    :cond_8
    const/16 p2, 0x42

    if-ne p1, p2, :cond_9

    .line 2229
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->hideWholeUI()V

    goto :goto_0

    :cond_9
    move v3, v5

    :cond_a
    :goto_0
    return v3

    .line 2227
    :cond_b
    :goto_1
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/module/PhotoModule;->volumeFocusKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 2286
    sget-object p2, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onKeyUp : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2287
    iget-boolean p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->bKeydownReturn:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 2288
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bKeydownReturn:Z

    return v0

    :cond_0
    const/16 p2, 0x50

    if-ne p1, p2, :cond_3

    .line 2293
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCapturing:Z

    if-nez p1, :cond_2

    .line 2294
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p1, :cond_1

    .line 2295
    invoke-virtual {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->cancelAutoFocus()V

    .line 2298
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz p1, :cond_2

    .line 2299
    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->clearFocusUI()V

    .line 2302
    :cond_2
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->showWholeUI()V

    .line 2303
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCancelCountdownByHalfPress:Z

    .line 2305
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    if-nez p1, :cond_7

    .line 2306
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->startFaceDetection()V

    goto :goto_0

    :cond_3
    const/16 p2, 0x18

    if-eq p1, p2, :cond_8

    const/16 p2, 0x19

    if-ne p1, p2, :cond_4

    goto :goto_1

    :cond_4
    const/16 p2, 0x42

    if-ne p1, p2, :cond_6

    .line 2311
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->showWholeUI()V

    .line 2312
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mVolumeButtonClickedFlag:Z

    .line 2313
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p1

    const-string p2, "ENTER_KEY"

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setCaptureTrigger(Ljava/lang/String;)V

    .line 2314
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkForShutterClick()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2315
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->hideShutterBtn()V

    .line 2317
    :cond_5
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    goto :goto_0

    :cond_6
    move v0, v1

    :cond_7
    :goto_0
    return v0

    .line 2309
    :cond_8
    :goto_1
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->volumeKeyUp()Z

    move-result p0

    return p0
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 1

    .line 1926
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setDisplayOrientation()V

    .line 1927
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/PhotoUI;->onLayoutOrientationChanged(Z)V

    .line 1928
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FLIP:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirror:Z

    if-eqz p1, :cond_0

    .line 1929
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateFlipPreference()V

    .line 1931
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAreaMatrix:Lcom/arcsoft/camera/engine/def/MAreaMatrix;

    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/engine/def/MAreaMatrix;->setOrientation(I)V

    return-void
.end method

.method public onLongPress(Ljava/lang/Object;II)V
    .locals 0

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method

.method public onMemoryStateChanged(I)V
    .locals 0

    .line 3519
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    return-void
.end method

.method public onOrientationChanged(I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    rsub-int p1, p1, 0x168

    .line 1464
    rem-int/lit16 p1, p1, 0x168

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mOrientation:I

    if-eqz p1, :cond_4

    const/16 v0, 0x5a

    if-eq p1, v0, :cond_3

    const/16 v0, 0xb4

    if-eq p1, v0, :cond_2

    const/16 v0, 0x10e

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x4

    .line 1476
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceOrientation:I

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    .line 1473
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceOrientation:I

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    .line 1470
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceOrientation:I

    goto :goto_0

    :cond_4
    const/4 p1, 0x3

    .line 1467
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFaceOrientation:I

    :goto_0
    return-void
.end method

.method public onPageClosed()V
    .locals 3

    const/4 v0, 0x0

    .line 3802
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bPageClosing:Z

    .line 3803
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 3804
    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->showHideFocusUI(Z)V

    .line 3806
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    if-eqz v1, :cond_1

    .line 3807
    invoke-virtual {v1}, Lcom/arcsoft/camera/OnScreenHint;->show()V

    .line 3809
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->isFaceDetectionEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3810
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    if-nez v1, :cond_2

    .line 3811
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->startFaceDetection()V

    .line 3815
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v1, :cond_3

    .line 3816
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->isShowFps()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 3817
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->showBenchmarkView(Z)V

    .line 3820
    :cond_3
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSelectedView:Landroid/view/View;

    if-eqz v1, :cond_4

    .line 3821
    invoke-virtual {v1, v0}, Landroid/view/View;->setSelected(Z)V

    const/4 v0, 0x0

    .line 3822
    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSelectedView:Landroid/view/View;

    .line 3824
    :cond_4
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_5

    .line 3825
    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/PhotoUI;->showWaringIndicators(Z)V

    .line 3828
    :cond_5
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/UIGlobalDef;->setNavigationBarToLowProfileMode(Landroid/app/Activity;)V

    return-void
.end method

.method public onPageOpend()V
    .locals 3

    .line 3770
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3771
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->showHideFocusUI(Z)V

    .line 3773
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3774
    invoke-virtual {v0}, Lcom/arcsoft/camera/OnScreenHint;->hide()V

    .line 3775
    iput-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraFocusHint:Lcom/arcsoft/camera/OnScreenHint;

    .line 3777
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_2

    .line 3778
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showZoomBar(Z)V

    .line 3779
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showSecondIndicators(Z)V

    .line 3780
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showWaringIndicators(Z)V

    .line 3781
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/PhotoUI;->updateIntentReview(ZLandroid/graphics/Bitmap;)V

    .line 3784
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_3

    .line 3787
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->showBenchmarkView(Z)V

    .line 3790
    :cond_3
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageOpend mIsFaceDetectionStarted = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 3791
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    if-eqz v0, :cond_4

    .line 3793
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->clearFaces()V

    .line 3795
    :cond_4
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSelectedView:Landroid/view/View;

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    .line 3796
    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 3797
    :cond_5
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/UIGlobalDef;->setNavigationBarToNormal(Landroid/app/Activity;)V

    return-void
.end method

.method public onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)Z
    .locals 9

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    if-nez p3, :cond_0

    goto :goto_1

    .line 3599
    :cond_0
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object p2

    invoke-interface {p2}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result p2

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    const/4 p1, 0x2

    new-array v3, p1, [Ljava/nio/ByteBuffer;

    .line 3601
    invoke-virtual {p3}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    aput-object p1, v3, v0

    .line 3602
    invoke-virtual {p3}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object p1

    aput-object p1, v3, v1

    .line 3603
    invoke-virtual {p3}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v6

    .line 3605
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    if-eqz p1, :cond_2

    .line 3606
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    iget v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    iget v5, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    const/4 v7, 0x1

    iget v8, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDetectType:I

    invoke-interface/range {v2 .. v8}, Lcom/arcsoft/camera/module/PreviewCallBack;->onPreviewFrame([Ljava/nio/ByteBuffer;IIIII)V

    goto :goto_0

    .line 3610
    :cond_1
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    if-eqz p2, :cond_2

    .line 3611
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptorPreviewCallback:Lcom/arcsoft/camera/module/PreviewCallBack;

    iget v6, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    iget v5, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    const/4 v7, 0x1

    iget v8, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDetectType:I

    move-object v3, p1

    move v4, v6

    invoke-interface/range {v2 .. v8}, Lcom/arcsoft/camera/module/PreviewCallBack;->onPreviewFrame([Ljava/nio/ByteBuffer;IIIII)V

    :cond_2
    :goto_0
    return v1

    .line 3588
    :cond_3
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "onPreviewFrame ---> camera == null || image == null"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0
.end method

.method protected onPreviewSizeChanged(II)V
    .locals 1

    .line 878
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/PhotoUI;->onPreviewSizeChanged(II)V

    add-int/lit8 p1, p1, 0x3f

    shr-int/lit8 p1, p1, 0x6

    shl-int/lit8 p1, p1, 0x6

    mul-int/2addr p1, p2

    .line 881
    new-array p2, p1, [B

    iput-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRltData0:[B

    .line 882
    div-int/lit8 p1, p1, 0x2

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRltData1:[B

    return-void
.end method

.method protected onPreviewStarted()V
    .locals 3

    .line 835
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->onCameraPreviewStarted()V

    .line 836
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onCaptureAlgorithmProcessing()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 837
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 838
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->checkGalleryVisibility()V

    .line 839
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 840
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 843
    :cond_0
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    .line 844
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->startFaceDetection()V

    .line 845
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewSize()V

    return-void
.end method

.method protected onPreviewStopped()V
    .locals 3

    const/4 v0, 0x0

    .line 849
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    .line 850
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPreviewStopped set mIsFaceDetectionStarted"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onPreviewUIDestroyed()V
    .locals 2

    .line 893
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onPreviewUIDestroyed"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 894
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 895
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 896
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->stopPreview()V

    :cond_0
    return-void
.end method

.method public onPreviewUIReady()V
    .locals 2

    .line 887
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onPreviewUIReady"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 888
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->startPreview()V

    return-void
.end method

.method public onRemainingSecondsChanged(I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 5

    .line 3530
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 3532
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->mMData:[F

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 3534
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->mGData:[F

    :goto_0
    const/4 v1, 0x0

    move v2, v1

    :goto_1
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 3539
    iget-object v3, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v3, v3, v2

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 3541
    :cond_1
    sget-object p1, Lcom/arcsoft/camera/module/PhotoModule;->mR:[F

    const/4 v0, 0x0

    sget-object v2, Lcom/arcsoft/camera/module/PhotoModule;->mGData:[F

    sget-object v4, Lcom/arcsoft/camera/module/PhotoModule;->mMData:[F

    invoke-static {p1, v0, v2, v4}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    new-array v0, v3, [F

    .line 3543
    invoke-static {p1, v0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    const/high16 p1, 0x43340000    # 180.0f

    aget v0, v0, v1

    mul-float/2addr v0, p1

    float-to-double v0, v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    double-to-int p1, v0

    .line 3544
    rem-int/lit16 p1, p1, 0x168

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mHeading:I

    if-gez p1, :cond_2

    add-int/lit16 p1, p1, 0x168

    .line 3546
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mHeading:I

    :cond_2
    return-void
.end method

.method public onSettingChanged(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;)V
    .locals 0

    const-string p1, "pref_camera_flashmode_latest_key"

    .line 2555
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_camera_picturesize_back_latest_key"

    .line 2556
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_camera_picturesize_front_latest_key"

    .line 2557
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_beautyshot_skinsoften_key"

    .line 2558
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_beautyshot_skinbright_key"

    .line 2559
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_beautyshot_slenderface_key"

    .line 2560
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_beautyshot_eyeenlarge_key"

    .line 2561
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_beautyshot_blush_key"

    .line 2562
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_beautyshot_blur_strength_key"

    .line 2563
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_camera_grid_lines"

    .line 2564
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_camera_countdown_duration_key"

    .line 2565
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_volume_key"

    .line 2566
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_debug_hdr_ev_normal"

    .line 2567
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_debug_hdr_ev_low"

    .line 2568
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_debug_hdr_ev_high"

    .line 2569
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_debug_hdr_tone"

    .line 2570
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "pref_debug_hdr_brightness"

    .line 2571
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string p1, "pref_shutter_sound_key"

    .line 2575
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2576
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterShutterSound()V

    :cond_1
    const-string p1, "pref_preview_ratio_front_key"

    .line 2579
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    const-string p1, "pref_preview_ratio_back_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_0

    :cond_2
    const-string p1, "pref_camera_scenemode_key"

    .line 2584
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2585
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersSceneMode()V

    return-void

    :cond_3
    const-string p1, "pref_camera_face_detection_key"

    .line 2589
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2590
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterFaceDetection()V

    return-void

    :cond_4
    const-string p1, "pref_camera_focusmode_key"

    .line 2594
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2595
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFocusModeEx()V

    :cond_5
    const-string p1, "pref_camera_flashmode_key"

    .line 2598
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2599
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFlashMode()V

    :cond_6
    const-string p1, "pref_camera_exposure_key"

    .line 2602
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 2603
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersExposureCompensation()V

    :cond_7
    const-string p1, "pref_white_balance_key"

    .line 2606
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 2607
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersWhiteBalance()V

    :cond_8
    const-string p1, "pref_camera_anti_flicker_key"

    .line 2610
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2611
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersAntibanding()V

    :cond_9
    const-string p1, "pref_color_effect_key"

    .line 2614
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 2615
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersColorEffect()V

    :cond_a
    const-string p1, "pref_camera_iso_key"

    .line 2617
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 2618
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersISO()V

    :cond_b
    const-string p1, "pref_camera_exposure_time_key"

    .line 2620
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 2621
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersExposureTime()V

    :cond_c
    const-string p1, "pref_camera_focus_distance_key"

    .line 2623
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 2624
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFocusDistance()V

    :cond_d
    const-string p1, "pref_camera_picturesize_back_key"

    .line 2626
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    const-string p1, "pref_camera_picturesize_front_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 2627
    :cond_e
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result p1

    if-nez p1, :cond_1a

    .line 2628
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersPictureSize()V

    .line 2629
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersJpegThumbnailSize()V

    :cond_f
    const-string p1, "pref_video_quality_back_key"

    .line 2636
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    const-string p1, "pref_video_quality_front_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 2637
    :cond_10
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersVideoSize()V

    :cond_11
    const-string p1, "pref_video_dvs_key"

    .line 2639
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 2640
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterVideoStablization()V

    :cond_12
    const-string p1, "pref_camera_recordlocation_key"

    .line 2643
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 2644
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterRecordLocation()V

    return-void

    :cond_13
    const-string p1, "pref_camera_filp_key"

    .line 2648
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 2649
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFlip()V

    :cond_14
    const-string p1, "pref_camera_touchcapture_key"

    .line 2651
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 2652
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersTouchCapture()V

    return-void

    :cond_15
    const-string p1, "pref_camera_denoise_key"

    .line 2656
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 2657
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersDenoise()V

    :cond_16
    const-string p1, "pref_hdr_burst_key"

    .line 2659
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17

    .line 2660
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersHdrBusrt()V

    :cond_17
    const-string p1, "pref_camera_front_angle_default"

    .line 2663
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 2664
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersWidthZoom()V

    .line 2667
    :cond_18
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz p1, :cond_19

    .line 2668
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    :cond_19
    return-void

    .line 2631
    :cond_1a
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCamera2PictureSize()V

    .line 2632
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersJpegThumbnailSize()V

    return-void

    .line 2580
    :cond_1b
    :goto_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterPreviewRatio()V

    :cond_1c
    :goto_1
    return-void
.end method

.method public onShutterButtonClick()V
    .locals 4

    const/4 v0, 0x0

    .line 1561
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->closePage(Z)V

    .line 1563
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkForShutterClick()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1567
    :cond_0
    sget-object v1, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onShutterButtonClick: mCameraState="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mVolumeButtonClickedFlag="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mVolumeButtonClickedFlag:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1569
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->showZoomBar(Z)V

    .line 1570
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->showSecondIndicators(Z)V

    .line 1571
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->showFirstIndicators(Z)V

    .line 1573
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/PhotoUI;->hideReview()V

    .line 1575
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 1576
    iput-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsCapturing:Z

    .line 1579
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_countdown_duration_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_1

    .line 1581
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1, v0}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    .line 1582
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->focusAndCapture()V

    goto :goto_0

    .line 1584
    :cond_1
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCancelCountdownByHalfPress:Z

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 1592
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->countdownBeforeCapture()Z

    :goto_0
    return-void

    .line 1585
    :cond_3
    :goto_1
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCancelCountdownByHalfPress:Z

    .line 1586
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->cancelCountDown()V

    .line 1587
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->hideShutterBtn()V

    .line 1588
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->focusAndCapture()V

    .line 1589
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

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

.method public onSingleTapUp(Landroid/view/View;II)V
    .locals 0

    .line 1985
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkForSingleTag()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 1988
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1989
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->printParameters()V

    .line 1991
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->doSingleTap()Z

    move-result p1

    if-nez p1, :cond_2

    return-void

    .line 1994
    :cond_2
    sget-object p1, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "[fourTag] onSingleTapUp, enableTouchCap = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCap:Z

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;Z)Z
    .locals 4

    .line 2009
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_8

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    return v0

    .line 2023
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 2024
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    .line 2025
    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->lastX:F

    iget v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->lastY:F

    invoke-direct {p0, v2, v3, p1, p2}, Lcom/arcsoft/camera/module/PhotoModule;->ifMoved(FFFF)Z

    move-result p1

    if-nez p1, :cond_1

    if-nez p3, :cond_2

    .line 2026
    :cond_1
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bReadeyToTouchCap:Z

    .line 2027
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bTouchWhenCountdown:Z

    :cond_2
    return v0

    .line 2033
    :cond_3
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCap:Z

    if-eqz p1, :cond_7

    if-eqz p3, :cond_7

    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bReadeyToTouchCap:Z

    if-eqz p1, :cond_7

    .line 2034
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2035
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    return v0

    .line 2039
    :cond_4
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bTouchWhenCountdown:Z

    if-eqz p1, :cond_5

    .line 2040
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bTouchWhenCountdown:Z

    .line 2041
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result p1

    if-nez p1, :cond_5

    return v0

    .line 2044
    :cond_5
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->bReadeyToTouchCap:Z

    .line 2045
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object p1

    const-string p2, "TOUCH_CAPTURE"

    invoke-virtual {p1, p2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->setCaptureTrigger(Ljava/lang/String;)V

    .line 2046
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkForShutterClick()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2047
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->hideShutterBtn()V

    .line 2049
    :cond_6
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    :cond_7
    return v0

    .line 2012
    :cond_8
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCap:Z

    if-eqz p1, :cond_9

    if-eqz p3, :cond_9

    .line 2013
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bReadeyToTouchCap:Z

    .line 2014
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->lastX:F

    .line 2015
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->lastY:F

    .line 2016
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/PhotoUI;->isCountingDown()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2017
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->bTouchWhenCountdown:Z

    :cond_9
    return v0
.end method

.method public onZoomChanged(F)V
    .locals 1

    .line 3495
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 3498
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mZoomValue:F

    .line 3499
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez p1, :cond_1

    goto :goto_0

    .line 3503
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mZoomValue:F

    invoke-interface {p1, v0}, Lcom/arcsoft/camera/app/AppController;->backupZoomValue(F)V

    .line 3504
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mZoomValue:F

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setZoomRatio(F)V

    .line 3505
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public onZoomStarted()V
    .locals 0

    return-void
.end method

.method public pause()V
    .locals 4

    const/4 v0, 0x1

    .line 1832
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    .line 1833
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResumeTaskRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1834
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    invoke-virtual {v1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1836
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    invoke-virtual {v1, p0, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 1838
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1840
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorMgr:Landroid/hardware/SensorManager;

    invoke-virtual {v1, p0, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 1844
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_2

    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    if-eqz v1, :cond_2

    .line 1845
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->cancelAutoFocus()V

    .line 1847
    :cond_2
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->cancelCountDown()V

    .line 1849
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1851
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lcom/arcsoft/camera/app/AppController;->enableKeepScreenOn(Z)V

    .line 1852
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->stopFaceDetection()V

    .line 1853
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->onPause()V

    .line 1855
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_3

    .line 1856
    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->removeMessages()V

    .line 1858
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraServices;->getMemoryManager()Lcom/arcsoft/camera/app/MemoryManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/MemoryManager;->removeListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V

    .line 1859
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-interface {v0, v3}, Lcom/arcsoft/camera/app/AppController;->removeCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 1860
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-interface {v0, v3}, Lcom/arcsoft/camera/app/AppController;->removeCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 1862
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->removeSettingListener()V

    .line 1866
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->stopPreview()V

    .line 1873
    iput v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    .line 1874
    iput v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    .line 1875
    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRltData0:[B

    .line 1876
    iput-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRltData1:[B

    return-void
.end method

.method protected refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 3996
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$18;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$18;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public removeSettingListener()V
    .locals 1

    .line 1896
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 1897
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    return-void
.end method

.method public resetConfirm()V
    .locals 2

    .line 1902
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraSceneMode:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    .line 1903
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsNeedApplyMoreTimeForScene:Z

    .line 1905
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resetZoomValue()V

    .line 1906
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1907
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersPictureSize()V

    goto :goto_0

    .line 1909
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCamera2PictureSize()V

    .line 1911
    :goto_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersJpegThumbnailSize()V

    .line 1912
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterPreviewRatio()V

    .line 1913
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersVideoSize()V

    .line 1914
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersZSL()V

    .line 1915
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersDenoise()V

    .line 1916
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateFlipPreference()V

    .line 1917
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFlip()V

    const/4 v0, -0x1

    .line 1918
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraParam(I)V

    .line 1920
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 1921
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    return-void
.end method

.method public resume()V
    .locals 3

    const/4 v0, 0x0

    .line 1815
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPaused:Z

    .line 1821
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isResumeFromLockscreen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1822
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "On resume, from lock screen."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1823
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResumeTaskRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x14

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1825
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "On resume."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1826
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onResumeTasks()V

    :goto_0
    return-void
.end method

.method public rotateUI(I)V
    .locals 0

    .line 1484
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz p0, :cond_0

    .line 1485
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->rotateUI(I)V

    :cond_0
    return-void
.end method

.method protected saveFinalPhoto([BLcom/arcsoft/camera/utils/NamedImages$NamedEntity;Lcom/arcsoft/camera/exif/ExifInterface;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v10, p3

    if-nez v2, :cond_0

    return-void

    .line 1183
    :cond_0
    invoke-static/range {p3 .. p3}, Lcom/arcsoft/camera/Exif;->getOrientation(Lcom/arcsoft/camera/exif/ExifInterface;)I

    move-result v9

    const/4 v1, 0x0

    .line 1184
    iput-boolean v1, v0, Lcom/arcsoft/camera/module/PhotoModule;->mVolumeButtonClickedFlag:Z

    .line 1186
    invoke-virtual {v0, v10}, Lcom/arcsoft/camera/module/PhotoModule;->getImageSizeFromJpeg(Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera2/portability/Size;

    move-result-object v1

    const/4 v13, 0x0

    if-nez p2, :cond_1

    move-object v3, v13

    goto :goto_0

    .line 1188
    :cond_1
    invoke-virtual/range {p2 .. p2}, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->getTitle()Ljava/lang/String;

    move-result-object v3

    :goto_0
    if-nez p2, :cond_2

    .line 1189
    iget-wide v4, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCaptureStartTime:J

    goto :goto_1

    :cond_2
    invoke-virtual/range {p2 .. p2}, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->getDate()J

    move-result-wide v4

    .line 1191
    :goto_1
    iget-object v6, v0, Lcom/arcsoft/camera/module/PhotoModule;->mDebugUri:Landroid/net/Uri;

    if-eqz v6, :cond_3

    .line 1192
    invoke-virtual/range {p0 .. p1}, Lcom/arcsoft/camera/module/PhotoModule;->saveToDebugUri([B)V

    if-eqz v3, :cond_3

    .line 1194
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DEBUG_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1198
    :cond_3
    invoke-virtual/range {p3 .. p3}, Lcom/arcsoft/camera/exif/ExifInterface;->hasThumb()Z

    move-result v6

    if-nez v6, :cond_5

    .line 1199
    sget-object v6, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v7, "No thumbnail exif!"

    invoke-static {v6, v7}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 v6, 0x7800

    .line 1200
    invoke-static {v2, v6}, Lcom/arcsoft/camera/utils/BitmapUtil;->createBitmapFromStream([BI)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v9, :cond_4

    .line 1203
    invoke-static {v6, v9}, Lcom/arcsoft/camera/utils/BitmapUtil;->rotateBitmap(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v6

    :cond_4
    if-eqz v6, :cond_6

    .line 1206
    invoke-virtual {v10, v6}, Lcom/arcsoft/camera/exif/ExifInterface;->setCompressedThumb(Landroid/graphics/Bitmap;)Z

    goto :goto_2

    .line 1209
    :cond_5
    sget-object v6, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v7, "Has thumbnail exif!"

    invoke-static {v6, v7}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_6
    :goto_2
    if-eqz v3, :cond_9

    .line 1213
    iget v6, v0, Lcom/arcsoft/camera/module/PhotoModule;->mHeading:I

    if-ltz v6, :cond_7

    .line 1214
    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IMG_DIRECTION_REF:I

    const-string v7, "M"

    invoke-virtual {v10, v6, v7}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v6

    .line 1215
    sget v7, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IMG_DIRECTION:I

    new-instance v8, Lcom/arcsoft/camera/exif/Rational;

    iget v11, v0, Lcom/arcsoft/camera/module/PhotoModule;->mHeading:I

    int-to-long v11, v11

    const-wide/16 v14, 0x1

    invoke-direct {v8, v11, v12, v14, v15}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    invoke-virtual {v10, v7, v8}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v7

    .line 1216
    invoke-virtual {v10, v6}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 1217
    invoke-virtual {v10, v7}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 1220
    :cond_7
    invoke-direct/range {p0 .. p0}, Lcom/arcsoft/camera/module/PhotoModule;->getLocation()Landroid/location/Location;

    move-result-object v6

    .line 1221
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1c

    if-le v7, v8, :cond_8

    if-eqz v6, :cond_8

    .line 1222
    invoke-virtual {v6}, Landroid/location/Location;->getLatitude()D

    move-result-wide v7

    invoke-virtual {v6}, Landroid/location/Location;->getLongitude()D

    move-result-wide v11

    invoke-virtual {v10, v7, v8, v11, v12}, Lcom/arcsoft/camera/exif/ExifInterface;->addGpsTags(DD)Z

    .line 1224
    :cond_8
    invoke-direct/range {p0 .. p0}, Lcom/arcsoft/camera/module/PhotoModule;->setUsageDataManagerParams()V

    .line 1225
    iget-object v7, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-eqz v7, :cond_a

    iget-object v7, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v7}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v7

    if-eqz v7, :cond_a

    iget-object v7, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v7}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v7

    invoke-interface {v7}, Lcom/arcsoft/camera/app/CameraServices;->getMediaSaver()Lcom/arcsoft/camera/app/MediaSaver;

    move-result-object v7

    if-eqz v7, :cond_a

    .line 1226
    iget-object v7, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v7}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v7

    invoke-interface {v7}, Lcom/arcsoft/camera/app/CameraServices;->getMediaSaver()Lcom/arcsoft/camera/app/MediaSaver;

    move-result-object v7

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v8

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v11

    iget-object v12, v0, Lcom/arcsoft/camera/module/PhotoModule;->mOnMediaSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    iget-object v14, v0, Lcom/arcsoft/camera/module/PhotoModule;->mContentResolver:Landroid/content/ContentResolver;

    move-object v1, v7

    move-object/from16 v2, p1

    move v7, v8

    move v8, v11

    move-object/from16 v10, p3

    move-object v11, v12

    move-object v12, v14

    invoke-interface/range {v1 .. v12}, Lcom/arcsoft/camera/app/MediaSaver;->addImageFile([BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    goto :goto_3

    .line 1229
    :cond_9
    sget-object v1, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "Unbalanced name/data pair"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1232
    :cond_a
    :goto_3
    iget-object v1, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-eqz v1, :cond_b

    .line 1233
    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0, v13}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    .line 1235
    :cond_b
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "saveFinalPhoto --->"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected saveToDebugUri([B)V
    .locals 2

    .line 3557
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDebugUri:Landroid/net/Uri;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 3560
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mContentResolver:Landroid/content/ContentResolver;

    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v1

    .line 3561
    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 3562
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 3564
    :try_start_1
    sget-object p1, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Exception while writing debug jpeg file"

    invoke-static {p1, v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3566
    :goto_0
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    goto :goto_2

    :goto_1
    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 3567
    throw p0

    :cond_0
    :goto_2
    return-void
.end method

.method protected setAutoWhiteBalanceLockIfSupported()V
    .locals 1

    .line 2885
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAwbLockSupported:Z

    if-eqz v0, :cond_0

    .line 2886
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->getAeAwbLock()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setAutoWhiteBalanceLock(Z)V

    :cond_0
    return-void
.end method

.method protected setCameraParam(I)V
    .locals 1

    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_0

    .line 3436
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCameraParametersPreference()V

    :cond_0
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_1

    .line 3439
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersWidthZoom()V

    :cond_1
    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_2

    .line 3442
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCameraParametersInitialize()V

    .line 3444
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz p1, :cond_3

    .line 3445
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    :cond_3
    return-void
.end method

.method protected setCameraState(I)V
    .locals 0

    .line 1387
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    return-void
.end method

.method public setCurrentSavePath(Ljava/lang/String;)V
    .locals 0

    .line 2181
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCurrentSaveFile:Ljava/lang/String;

    return-void
.end method

.method public setDebugUri(Landroid/net/Uri;)V
    .locals 0

    .line 3552
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDebugUri:Landroid/net/Uri;

    return-void
.end method

.method protected setDisplayOrientation()V
    .locals 3

    .line 2344
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayRotation:I

    .line 2345
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDisplayRotation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayRotation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2347
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2349
    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    invoke-interface {v1, v2}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2351
    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayRotation:I

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getPreviewOrientation(I)I

    move-result v2

    iput v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    .line 2352
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getSensorOrientation()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSensorOrientation:I

    goto :goto_0

    :cond_0
    const-string v1, " provider.getCharacteristics is null! "

    .line 2354
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v1, " mAppController.getCameraProvider() is null! "

    .line 2357
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2360
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDisplayOrientation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2362
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->setDisplayOrientation(I)V

    .line 2364
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_2

    .line 2365
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->setDisplayOrientation(I)V

    .line 2368
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_3

    .line 2369
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayRotation:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setDisplayOrientation(I)V

    .line 2372
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirror:Z

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera/app/CameraAppUI;->setGlSurfaceviewOrientationMirror(IZ)V

    return-void
.end method

.method public setExposureCompensation(I)V
    .locals 2

    .line 3361
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxExposureCompensationFunc()I

    move-result v0

    .line 3362
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMinExposureCompensationFunc()I

    move-result v1

    if-lt p1, v1, :cond_0

    if-gt p1, v0, :cond_0

    .line 3364
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setExposureCompensationIndex(I)V

    .line 3365
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3366
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v1, "pref_camera_exposure_key"

    invoke-virtual {v0, p0, v1, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 3368
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "invalid exposure range: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected setFocusAreasIfSupportedByPosition(II)V
    .locals 1

    .line 2909
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusAreaSupported:Z

    if-eqz v0, :cond_0

    .line 2910
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->getmFocusAreasCustom(II)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusAreas(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public setFocusParam()V
    .locals 1

    const/4 v0, 0x4

    .line 1438
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraParam(I)V

    return-void
.end method

.method protected setGalleryClickEnabled(Z)V
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_0

    .line 318
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/PhotoUI;->setAutoReviewEnabled(Z)V

    .line 319
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 320
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object p0

    const v0, 0x7f0900e2

    invoke-virtual {p0, v0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->enableButton(IZ)V

    :cond_1
    return-void
.end method

.method protected setMeteringAreasIfSupportedByPosition(II)V
    .locals 1

    .line 2903
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMeteringAreaSupported:Z

    if-eqz v0, :cond_0

    .line 2904
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/FocusOverlayManager;->getMeteringAreasCustom(II)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setMeteringAreas(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method protected setPreviewCallbackSize(Lcom/arcsoft/camera2/portability/Size;)V
    .locals 1

    .line 3990
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3991
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPreviewCallbackSize(Lcom/arcsoft/camera2/portability/Size;)Z

    :cond_0
    return-void
.end method

.method public setResultFilePath(Ljava/lang/String;)V
    .locals 0

    .line 2189
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mResultFilePath:Ljava/lang/String;

    return-void
.end method

.method protected setupPreview()V
    .locals 3

    .line 2377
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "setupPreview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2378
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v1, :cond_0

    const-string p0, "attempted to start preview before camera device"

    .line 2379
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 2384
    :cond_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSnapshotOnIdle:Z

    if-nez v1, :cond_2

    .line 2385
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->getFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-ne v1, v2, :cond_1

    .line 2386
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->cancelAutoFocus()V

    .line 2388
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->setAeAwbLock(Z)V

    :cond_2
    const-string v1, "startPreview"

    .line 2391
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2395
    new-instance v0, Lcom/arcsoft/camera/module/PhotoModule$12;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/module/PhotoModule$12;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    .line 2405
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2406
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreview()V

    .line 2407
    invoke-interface {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;->onPreviewStarted()V

    goto :goto_0

    .line 2409
    :cond_3
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreviewWithCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V

    :goto_0
    return-void
.end method

.method public startFaceDetection()V
    .locals 5

    .line 1066
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startFaceDetection <--- mIsFaceDetectionStarted = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1067
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkStartFace()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1071
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->isFaceDetectionSupported()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 1074
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1076
    new-instance v1, Landroid/graphics/Rect;

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    iget v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    iget v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1077
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/CameraSettings;->getActiveArray()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/arcsoft/camera/facial/FacialAdaptor;->setCamera2Params(Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 1079
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayOrientation:I

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/PhotoUI;->onStartFaceDetection(IZ)V

    .line 1081
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    iget v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/facial/FacialAdaptor;->startFaceDetection(II)V

    const/4 v1, 0x1

    .line 1086
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    .line 1087
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startFaceDetection set mIsFaceDetectionStarted "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public startPreview()V
    .locals 3

    .line 2444
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    .line 2445
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "attempted to start preview before camera device"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 2450
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->checkPreviewPreconditions()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 2454
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mErrorCb:Lcom/arcsoft/camera/CameraErrorCallback;

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V

    .line 2456
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMirror:Z

    .line 2457
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->setMirror(Z)V

    .line 2459
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setDisplayOrientation()V

    .line 2461
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateFlipPreference()V

    .line 2463
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mSnapshotOnIdle:Z

    const/4 v1, 0x0

    if-nez v0, :cond_3

    .line 2466
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->getFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-ne v0, v2, :cond_2

    .line 2467
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->cancelAutoFocus()V

    .line 2469
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->setAeAwbLock(Z)V

    .line 2471
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-nez v0, :cond_4

    .line 2472
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersPictureSize()V

    goto :goto_0

    .line 2474
    :cond_4
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateCamera2PictureSize()V

    .line 2476
    :goto_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersJpegThumbnailSize()V

    .line 2478
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersVideoSize()V

    .line 2480
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterPreviewRatio()V

    .line 2482
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFlashMode()V

    .line 2484
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersZSL()V

    .line 2486
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersDenoise()V

    .line 2488
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersFlip()V

    .line 2490
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->getDataFormatInModule()I

    move-result v0

    .line 2491
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoFormat()I

    move-result v2

    if-eq v0, v2, :cond_5

    .line 2493
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v2, :cond_5

    .line 2495
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStopped()V

    .line 2496
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    .line 2497
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopPreview()V

    .line 2499
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPhotoFormat(I)V

    .line 2503
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->closePreviewTexture()V

    :cond_5
    const/4 v0, -0x1

    .line 2507
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraParam(I)V

    .line 2509
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    const/4 v0, 0x1

    .line 2511
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    .line 2513
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "startPreview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2517
    new-instance v0, Lcom/arcsoft/camera/module/PhotoModule$13;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/module/PhotoModule$13;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    .line 2527
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2528
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreview()V

    .line 2529
    invoke-interface {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;->onPreviewStarted()V

    goto :goto_1

    .line 2531
    :cond_6
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreviewWithCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V

    :goto_1
    return-void
.end method

.method public stopFaceDetection()V
    .locals 3

    .line 1108
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopFaceDetection <---- mIsFaceDetectionStarted = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1109
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 1115
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->isFaceDetectionSupported()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1117
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/PhotoUI;->onStopFaceDetection()V

    .line 1118
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-virtual {v1}, Lcom/arcsoft/camera/facial/FacialAdaptor;->stopFaceDetection()V

    const/4 v1, 0x0

    .line 1119
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    .line 1120
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopFaceDetection set mIsFaceDetectionStarted "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsFaceDetectionStarted:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 1110
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz p0, :cond_3

    .line 1111
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI;->onStopFaceDetection()V

    :cond_3
    return-void
.end method

.method public stopPreview()V
    .locals 2

    .line 2541
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraState:I

    if-eqz v0, :cond_0

    .line 2542
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "stopPreview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2544
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStopped()V

    .line 2545
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopPreview()V

    :cond_0
    const/4 v0, 0x0

    .line 2547
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->setCameraState(I)V

    .line 2548
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz p0, :cond_1

    .line 2549
    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->onPreviewStopped()V

    :cond_1
    return-void
.end method

.method public unInit()V
    .locals 2

    .line 1881
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_0

    .line 1882
    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->releaseIndicators()V

    .line 1883
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->releaseHandler()V

    .line 1885
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->showBenchmarkView(Z)V

    .line 1886
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->showCustomImageView(Z)V

    .line 1887
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFacialAdaptor:Lcom/arcsoft/camera/facial/FacialAdaptor;

    if-eqz v0, :cond_1

    .line 1888
    invoke-virtual {v0}, Lcom/arcsoft/camera/facial/FacialAdaptor;->stopFaceDetection()V

    .line 1890
    :cond_1
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    .line 1891
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->removeSettingListener()V

    return-void
.end method

.method protected updateCamera2PictureSize()V
    .locals 8

    .line 3832
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3834
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3835
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedPhotoSizes()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    .line 3838
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "pref_camera_picturesize_front_key"

    goto :goto_0

    :cond_1
    const-string v3, "pref_camera_picturesize_back_key"

    :goto_0
    const-string v4, "default_scope"

    .line 3839
    invoke-virtual {v0, v4, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 3840
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_3

    :cond_2
    const-string v4, "4:3"

    :cond_3
    if-eqz v1, :cond_5

    .line 3843
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v5, v2, [Ljava/lang/String;

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v2, :cond_4

    .line 3845
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/arcsoft/camera2/portability/Size;

    invoke-static {v7}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeToSetting(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 3847
    :cond_4
    invoke-static {v1, v4}, Lcom/arcsoft/camera/settings/SettingsUtil;->findLargestSizeIndexOfCertainRatio(Ljava/util/List;Ljava/lang/String;)I

    move-result v2

    .line 3848
    invoke-virtual {v0, v3, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->setDefaults(Ljava/lang/String;Ljava/lang/String;)V

    .line 3849
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-static {v0}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeToSetting(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v2

    .line 3850
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateCamera2PictureSize, max photo size chosen:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", ratio="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_5
    if-eqz v2, :cond_6

    .line 3853
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    .line 3855
    invoke-static {v4}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/Size;

    .line 3857
    invoke-direct {p0, v2}, Lcom/arcsoft/camera/module/PhotoModule;->helpCamera2PictureSize(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method public updateCameraOrientation()V
    .locals 2

    .line 1953
    iget v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDisplayRotation:I

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 1954
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->setDisplayOrientation()V

    :cond_0
    return-void
.end method

.method protected updateCameraParametersInitialize()V
    .locals 2

    .line 2678
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setRecordingHintEnabled(Z)V

    .line 2680
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterVideoStablization()V

    .line 2682
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersAntibanding()V

    .line 2684
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersColorEffect()V

    .line 2686
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParametersWhiteBalance()V

    .line 2688
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterFaceDetection()V

    .line 2690
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateGridLine()V

    return-void
.end method

.method protected updateCameraParametersZoom()V
    .locals 2

    .line 2695
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2696
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mZoomValue:F

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setZoomRatio(F)V

    :cond_0
    return-void
.end method

.method protected updateCapabilitiesForScene()V
    .locals 3

    .line 3180
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->updateCapabilities(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V

    .line 3181
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 3182
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterFaceDetection()V

    .line 3183
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mIsNeedApplyMoreTimeForScene:Z

    if-nez v0, :cond_0

    .line 3184
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreferencesForScene()V

    :cond_0
    return-void
.end method

.method protected updateGridLine()V
    .locals 3

    .line 2728
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_grid_lines"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2729
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2730
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->showGridLines()V

    goto :goto_0

    .line 2732
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideGridLines()V

    :goto_0
    return-void
.end method

.method protected updateParameterFaceDetection()V
    .locals 3

    .line 2720
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->isFaceDetectionSupported()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2723
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_face_detection_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 2724
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFaceDetection(Z)V

    return-void
.end method

.method protected updateParameterPreviewRatio()V
    .locals 9

    .line 2762
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 2766
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    .line 2767
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 2768
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-nez v2, :cond_1

    goto/16 :goto_2

    .line 2771
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "pref_preview_ratio_front_key"

    goto :goto_0

    :cond_2
    const-string v2, "pref_preview_ratio_back_key"

    :goto_0
    const-string v3, "default_scope"

    if-eqz v0, :cond_4

    .line 2772
    invoke-virtual {v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSetDefaultWithScope(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 2774
    iget-object v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 2775
    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v5

    if-eqz v5, :cond_3

    .line 2776
    invoke-virtual {p0, v4}, Lcom/arcsoft/camera/module/PhotoModule;->getPreviewRatioString(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_3
    const-string v4, "4:3"

    .line 2779
    :goto_1
    invoke-virtual {v1, v3, v2, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->setDefaultWithScope(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2782
    :cond_4
    invoke-virtual {v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 2783
    invoke-virtual {v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getDefaultWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2784
    invoke-virtual {v1, v3, v2, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2796
    :cond_5
    invoke-virtual {v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ":"

    .line 2797
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 2798
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v5, 0x1

    add-int/2addr v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 2799
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedPreviewSizesFunc()Ljava/util/List;

    move-result-object v2

    .line 2800
    new-instance v6, Lcom/arcsoft/camera2/portability/Size;

    const/16 v7, 0x500

    const/16 v8, 0x2d0

    invoke-direct {v6, v7, v8}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    .line 2808
    invoke-virtual {p0, v2, v3, v1}, Lcom/arcsoft/camera/module/PhotoModule;->getProperPreviewSize(Ljava/util/List;II)Lcom/arcsoft/camera2/portability/Size;

    move-result-object v1

    .line 2811
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v2, :cond_6

    if-eqz v1, :cond_6

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/Size;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 2812
    sget-object v2, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setting preview size. optimal: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "original: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2813
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStopped()V

    .line 2814
    invoke-virtual {p0, v4}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    .line 2815
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopPreview()V

    .line 2816
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPreviewSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 2817
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->setPreviewCallbackSize(Lcom/arcsoft/camera2/portability/Size;)V

    .line 2818
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    .line 2819
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 2821
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updateParameterFaceDetection()V

    .line 2822
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->closePreviewTexture()V

    .line 2823
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v2

    invoke-virtual {v2}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 2826
    new-instance v0, Lcom/arcsoft/camera/module/PhotoModule$14;

    invoke-direct {v0, p0, v1}, Lcom/arcsoft/camera/module/PhotoModule$14;-><init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera2/portability/Size;)V

    .line 2835
    iput-boolean v5, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewRatioChanged:Z

    .line 2836
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v2, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreviewWithCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V

    .line 2838
    invoke-virtual {p0, v5}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewCallback(Z)V

    .line 2839
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->updatePreviewSize()V

    :cond_6
    :goto_2
    return-void
.end method

.method protected updateParameterRecordLocation()V
    .locals 3

    .line 2712
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_recordlocation_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2713
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/LocationManager;->recordLocation(Z)V

    goto :goto_0

    .line 2715
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/LocationManager;->recordLocation(Z)V

    :goto_0
    return-void
.end method

.method protected updateParameterShutterSound()V
    .locals 3

    .line 2870
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    .line 2871
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_shutter_sound_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 2872
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->enableShutterSound(Z)V

    :cond_0
    return-void
.end method

.method protected updateParameterVideoStablization()V
    .locals 3

    .line 2701
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2702
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 2703
    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_video_dvs_key"

    .line 2702
    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2704
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setVideoStabilization(Z)V

    goto :goto_0

    .line 2706
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setVideoStabilization(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected updateParametersDenoise()V
    .locals 3

    .line 3232
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->DENOISE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3236
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3237
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_denoise_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 3238
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setDenoise(Z)V

    return-void
.end method

.method protected updateParametersExposureTime()V
    .locals 4

    .line 3303
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3304
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_exposure_time_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Auto"

    .line 3305
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3306
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera2/portability/CameraSettings;->setExposureTime(J)V

    .line 3307
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resetFlashOff()V

    goto :goto_0

    .line 3309
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setISO(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)V

    :goto_0
    return-void
.end method

.method protected updateParametersFlashMode()V
    .locals 4

    .line 3209
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3211
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 3212
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 3214
    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_flashmode_key"

    .line 3213
    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3212
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->flashModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object v0

    .line 3216
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3217
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFlashMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)V

    :cond_0
    return-void
.end method

.method protected updateParametersFlip()V
    .locals 3

    .line 3242
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FLIP:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3246
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3247
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_filp_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3248
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFlip(Ljava/lang/String;)V

    return-void
.end method

.method protected updateParametersFocusDistance()V
    .locals 3

    .line 3314
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "updateParametersFocusDistance"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 3315
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3316
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_focus_distance_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Auto"

    .line 3317
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 3318
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusDistance(F)V

    goto :goto_0

    .line 3320
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/high16 v0, -0x40800000    # -1.0f

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusDistance(F)V

    :goto_0
    return-void
.end method

.method protected updateParametersFocusMode()V
    .locals 4

    .line 2915
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2916
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->overrideFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    .line 2917
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->name()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_focusmode_key"

    invoke-virtual {v0, v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 2919
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->overrideFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    .line 2921
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->getFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    return-void
.end method

.method protected updateParametersFocusModeEx()V
    .locals 4

    .line 2925
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v0

    .line 2926
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 2927
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_focusmode_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2928
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->focusModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    .line 2929
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2930
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    :cond_0
    return-void
.end method

.method protected updateParametersHdrBusrt()V
    .locals 3

    .line 3256
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->HDR_BURST:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3260
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3261
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_hdr_burst_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 3262
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setHdrBurst(Z)V

    return-void
.end method

.method protected updateParametersISO()V
    .locals 4

    .line 3292
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3293
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_iso_key"

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->isoFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object v0

    .line 3294
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3295
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setISO(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)V

    .line 3297
    :cond_0
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->ISOAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    if-eq v0, v1, :cond_1

    .line 3298
    invoke-direct {p0}, Lcom/arcsoft/camera/module/PhotoModule;->resetFlashOff()V

    :cond_1
    return-void
.end method

.method protected updateParametersPictureSize()V
    .locals 8

    .line 2965
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    .line 2966
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "attempting to set picture size without caemra device"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2970
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 2971
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->isCameraFrontFacing()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "pref_camera_picturesize_front_key"

    goto :goto_0

    :cond_1
    const-string v2, "pref_camera_picturesize_back_key"

    :goto_0
    const-string v3, "default_scope"

    .line 2972
    invoke-virtual {v1, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 2973
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    const-string v3, "4:3"

    .line 2975
    :cond_3
    iget-object v4, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedPhotoSizes()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 2977
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    new-array v5, v0, [Ljava/lang/String;

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v0, :cond_4

    .line 2979
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/arcsoft/camera2/portability/Size;

    invoke-static {v7}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeToSetting(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 2981
    :cond_4
    invoke-static {v4, v3}, Lcom/arcsoft/camera/settings/SettingsUtil;->findLargestSizeIndexOfCertainRatio(Ljava/util/List;Ljava/lang/String;)I

    move-result v0

    .line 2982
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/arcsoft/camera2/portability/Size;

    invoke-static {v5}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeToSetting(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v2, v5}, Lcom/arcsoft/camera/settings/SettingsManager;->setDefaults(Ljava/lang/String;Ljava/lang/String;)V

    .line 2983
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera2/portability/Size;

    invoke-static {v0}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeToSetting(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;

    move-result-object v0

    .line 2985
    :cond_5
    sget-object v1, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateParametersPictureSize, maxsize="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " ratio="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz v0, :cond_6

    .line 2986
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    .line 2987
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/module/PhotoModule;->helpPictureSize(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method protected updateParametersTouchCapture()V
    .locals 3

    .line 3252
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_touchcapture_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mTouchCap:Z

    return-void
.end method

.method protected updateParametersVideoSize()V
    .locals 9

    .line 3092
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3093
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    invoke-interface {v1, v2}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isFrontCamera()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "pref_video_quality_front_key"

    goto :goto_0

    :cond_0
    const-string v1, "pref_video_quality_back_key"

    :goto_0
    const-string v2, "default_scope"

    .line 3095
    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->isSet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 3096
    iget-object v3, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f030011

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    .line 3097
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    move v6, v5

    .line 3098
    :goto_1
    array-length v7, v3

    if-ge v6, v7, :cond_2

    .line 3099
    iget v7, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    aget-object v8, v3, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v7, v8}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 3100
    aget-object v7, v3, v6

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 3103
    :cond_2
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 3104
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->setDefaults(Ljava/lang/String;Ljava/lang/String;)V

    .line 3108
    :cond_3
    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 3113
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 3115
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    :cond_4
    const/4 v0, 0x1

    .line 3118
    :goto_2
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraId:I

    invoke-static {v1, v0}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3119
    new-instance v1, Lcom/arcsoft/camera2/portability/Size;

    invoke-static {v0}, Landroid/media/CamcorderProfile;->get(I)Landroid/media/CamcorderProfile;

    move-result-object v2

    iget v2, v2, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    invoke-static {v0}, Landroid/media/CamcorderProfile;->get(I)Landroid/media/CamcorderProfile;

    move-result-object v0

    iget v0, v0, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-direct {v1, v2, v0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    .line 3120
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setVideoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    :cond_5
    return-void
.end method

.method protected updateParametersZSL()V
    .locals 3

    .line 3222
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZSL:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3226
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3227
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_zsl_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 3228
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setZSL(Z)V

    return-void
.end method

.method protected updatePreferencesForScene()V
    .locals 4

    .line 3190
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 3191
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    .line 3193
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getWhiteBalance()Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->name()Ljava/lang/String;

    move-result-object v1

    .line 3194
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_white_balance_key"

    invoke-virtual {v0, v2, v3, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3196
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getAntibanding()Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->name()Ljava/lang/String;

    move-result-object v1

    .line 3197
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_anti_flicker_key"

    invoke-virtual {v0, v2, v3, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3199
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFlashMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->name()Ljava/lang/String;

    move-result-object v1

    .line 3200
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_flashmode_key"

    invoke-virtual {v0, v2, v3, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3202
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->name()Ljava/lang/String;

    move-result-object v1

    .line 3203
    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_focusmode_key"

    invoke-virtual {v0, v2, v3, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3205
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    return-void
.end method

.method public updatePreviewAspectRatio(F)V
    .locals 0

    .line 1021
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/AppController;->updateCameraPreviewAspectRatio(F)V

    return-void
.end method

.method protected updatePreviewCallback(Z)V
    .locals 3

    .line 3373
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updatePreviewCallback bSetCallback="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 3374
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 3377
    :cond_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mEnablePreviewCallback:Z

    if-ne v1, p1, :cond_1

    return-void

    .line 3381
    :cond_1
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mEnablePreviewCallback:Z

    if-eqz p1, :cond_6

    .line 3384
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-nez p1, :cond_2

    .line 3385
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 3387
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-nez p1, :cond_3

    return-void

    .line 3390
    :cond_3
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewCallbackSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 3391
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    if-nez v0, :cond_5

    .line 3392
    :cond_4
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object p1

    .line 3394
    :cond_5
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->helpCallbackUpdateSize(Lcom/arcsoft/camera2/portability/Size;)V

    const/4 p1, 0x1

    .line 3396
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->dumpKpiLog(Z)V

    goto :goto_0

    :cond_6
    const/4 p1, 0x0

    .line 3399
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbWidth:I

    .line 3400
    iput p1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mLastPreviewCbHeight:I

    .line 3401
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->dumpKpiLog(Z)V

    .line 3403
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewDataCallbackWithBuffer(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPreviewDataCallback;)V

    :goto_0
    return-void
.end method

.method protected updatePreviewSize()V
    .locals 3

    .line 854
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_5

    .line 855
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-nez v1, :cond_0

    .line 856
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 858
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz v0, :cond_5

    .line 859
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewCallbackSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 860
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    if-nez v1, :cond_2

    .line 861
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    :cond_2
    if-nez v0, :cond_3

    .line 864
    sget-object p0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "updatePreviewSize ---> size == null "

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 866
    :cond_3
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v2

    if-ne v1, v2, :cond_4

    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v2

    if-eq v1, v2, :cond_5

    .line 867
    :cond_4
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    .line 868
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewHeight:I

    .line 869
    iget v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewWidth:I

    mul-int v2, v1, v0

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPreviewDataLen:I

    .line 870
    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewSizeChanged(II)V

    :cond_5
    :goto_0
    return-void
.end method

.method protected updatePreviewSurfaceSize(Lcom/arcsoft/camera2/portability/Size;)V
    .locals 3

    .line 2852
    sget-object v0, Lcom/arcsoft/camera/module/PhotoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updatePreviewSurfaceSize : optimalSize = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mUI="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 2853
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule;->mArcCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v1, :cond_0

    const-string p0, "updatePreviewSurfaceSize : CameraDevice is null, return!!!"

    .line 2854
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 2857
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    if-eqz v0, :cond_1

    .line 2858
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v0

    if-eqz v0, :cond_1

    .line 2860
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    int-to-float v1, v1

    .line 2861
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 2860
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->updatePreviewAspectRatio(F)V

    .line 2862
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz p0, :cond_1

    .line 2863
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    .line 2864
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    .line 2863
    invoke-virtual {p0, v0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->setGlSurfaceviewPreviewSize(II)V

    :cond_1
    return-void
.end method

.method protected volumeKeyZoom(I)V
    .locals 1

    .line 2281
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/16 v0, 0x18

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->zoomOnce(Z)V

    return-void
.end method
