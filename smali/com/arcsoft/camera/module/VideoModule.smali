.class public Lcom/arcsoft/camera/module/VideoModule;
.super Lcom/arcsoft/camera/module/CameraModule;
.source "VideoModule.java"

# interfaces
.implements Lcom/arcsoft/camera/VideoController;
.implements Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;
.implements Landroid/media/MediaRecorder$OnErrorListener;
.implements Landroid/media/MediaRecorder$OnInfoListener;
.implements Lcom/arcsoft/camera/FocusOverlayManager$MyListener;
.implements Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/module/VideoModule$MainHandler;,
        Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;,
        Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;,
        Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;,
        Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;,
        Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;
    }
.end annotation


# static fields
.field protected static final FLASH_MODE:[Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field protected static final MSG_BLOCK_SHUTTER_BUTTON:I = 0x7

.field protected static final MSG_CHECK_DISPLAY_ROTATION:I = 0x4

.field protected static final MSG_ENABLE_SHUTTER_BUTTON:I = 0x6

.field protected static final MSG_SWITCH_CAMERA:I = 0x8

.field protected static final MSG_SWITCH_CAMERA_START_ANIMATION:I = 0x9

.field protected static final MSG_UPDATE_RECORD_TIME:I = 0x5

.field private static final SHUTTER_BUTTON_TIMEOUT:J = 0x1f4L


# instance fields
.field protected mActivity:Landroid/app/Activity;

.field private final mAutoFocusCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

.field private final mAutoFocusMoveCb:Ljava/lang/Object;

.field private final mBottomBarCallback:Landroid/view/View$OnClickListener;

.field protected mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field protected mCamcorderProfile:Landroid/media/CamcorderProfile;

.field mCameraAFMoveCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

.field protected mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

.field protected mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

.field private final mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

.field protected mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field protected mCameraDisplayOrientation:I

.field protected mCameraId:I

.field protected mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

.field protected mCaptureTimeLapse:Z

.field protected mClickedTime:J

.field protected mContentResolver:Landroid/content/ContentResolver;

.field protected mCurVideoFileName:Ljava/lang/String;

.field protected mCurVideoUri:Landroid/net/Uri;

.field protected mCurVideoUriFromMediaSaved:Z

.field protected mCurVideoValue:Landroid/content/ContentValues;

.field protected mDesiredPreviewH:I

.field protected mDesiredPreviewW:I

.field protected mDisplayRotation:I

.field protected mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

.field protected mIsInReviewMode:Z

.field protected mIsMediaRecorderRecording:Z

.field protected mIsMirror:Z

.field protected mIsWaiting4MediaSaver:Z

.field protected mJpegRotation:I

.field protected mLocationMgr:Lcom/arcsoft/camera/app/LocationManager;

.field protected final mMainHandler:Landroid/os/Handler;

.field protected mMaxVideoDuration:I

.field protected mNoisemaker:Landroid/media/MediaActionSound;

.field private final mOnAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private final mOnPhotoSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

.field protected mOnResumeTime:J

.field protected final mOnVideoSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

.field protected mOrientation:I

.field protected mOrientationForPhoto:I

.field protected mPaused:Z

.field protected mPostDelayShuttonClick:Z

.field protected mPreferenceRead:Z

.field protected mPreviewing:Z

.field protected mRecorder:Landroid/media/MediaRecorder;

.field protected mRecordingStartTime:J

.field protected mRecordingTimeCountsDown:Z

.field protected mSnapshotInProgress:Z

.field private mSupportContinuousPicture:Z

.field protected mSupportFocusArea:Z

.field protected mSupportMeteringArea:Z

.field protected mSupportSnapShot:Z

.field private mSupportVideoStabilization:Z

.field private mSupportZoom:Z

.field protected mSwitchingCamera:Z

.field protected mTimeBetweenTimeLapseFrameCaptureMs:I

.field private final mTopBarCallback:Landroid/view/View$OnClickListener;

.field protected mVideoFD:Landroid/os/ParcelFileDescriptor;

.field protected mVideoFilename:Ljava/lang/String;

.field protected mVideoUI:Lcom/arcsoft/camera/VideoUI;

.field protected mZoomValue:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 94
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "VideoModule"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 161
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->TORCH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sput-object v0, Lcom/arcsoft/camera/module/VideoModule;->FLASH_MODE:[Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/app/AppController;)V
    .locals 3

    .line 303
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/CameraModule;-><init>(Lcom/arcsoft/camera/app/AppController;)V

    const/4 p1, 0x0

    .line 107
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    .line 111
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSnapshotInProgress:Z

    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    .line 115
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    .line 118
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecordingTimeCountsDown:Z

    .line 119
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoUriFromMediaSaved:Z

    .line 120
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsWaiting4MediaSaver:Z

    .line 121
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSwitchingCamera:Z

    .line 127
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoFileName:Ljava/lang/String;

    .line 132
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    .line 136
    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewW:I

    .line 137
    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewH:I

    .line 138
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    .line 140
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreferenceRead:Z

    .line 141
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPostDelayShuttonClick:Z

    .line 142
    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDisplayRotation:I

    .line 143
    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDisplayOrientation:I

    .line 145
    new-instance v1, Lcom/arcsoft/camera/module/VideoModule$MainHandler;

    invoke-direct {v1, p0, v0}, Lcom/arcsoft/camera/module/VideoModule$MainHandler;-><init>(Lcom/arcsoft/camera/module/VideoModule;Lcom/arcsoft/camera/module/VideoModule$1;)V

    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    .line 146
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 147
    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mTimeBetweenTimeLapseFrameCaptureMs:I

    const/4 v1, -0x1

    .line 148
    iput v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    const-wide/16 v1, 0x0

    .line 150
    iput-wide v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mClickedTime:J

    .line 152
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    .line 153
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMirror:Z

    .line 155
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportFocusArea:Z

    .line 156
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportMeteringArea:Z

    .line 157
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportSnapShot:Z

    .line 169
    new-instance v1, Lcom/arcsoft/camera/module/VideoModule$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/VideoModule$1;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnVideoSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    .line 177
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportZoom:Z

    .line 178
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportVideoStabilization:Z

    .line 179
    iput-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportContinuousPicture:Z

    .line 181
    new-instance p1, Lcom/arcsoft/camera/module/VideoModule$2;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/VideoModule$2;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAFMoveCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    .line 187
    sget-boolean p1, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_AUTO_FOCUS_MOVE_CALLBACK:Z

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAFMoveCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    :cond_0
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAutoFocusMoveCb:Ljava/lang/Object;

    .line 189
    new-instance p1, Lcom/arcsoft/camera/module/VideoModule$3;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/VideoModule$3;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAutoFocusCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    .line 198
    new-instance p1, Lcom/arcsoft/camera/module/VideoModule$4;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/VideoModule$4;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnPhotoSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    .line 207
    new-instance p1, Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mTopBarCallback:Landroid/view/View$OnClickListener;

    .line 229
    new-instance p1, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/VideoModule$BottomBarClickListener;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mBottomBarCallback:Landroid/view/View$OnClickListener;

    .line 286
    new-instance p1, Lcom/arcsoft/camera/module/VideoModule$5;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/VideoModule$5;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    .line 294
    new-instance p1, Lcom/arcsoft/camera/module/VideoModule$6;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/module/VideoModule$6;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->switchCamera()V

    return-void
.end method

.method static synthetic access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 92
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/module/VideoModule;J)Z
    .locals 0

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/module/VideoModule;->preJudgeRecordCondition(J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->fetchAudioFocus()V

    return-void
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/module/VideoModule;)Ljava/lang/String;
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->getQuickMotionLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateRecordTime()V

    return-void
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/module/VideoModule;[BLandroid/location/Location;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/module/VideoModule;->storeImage([BLandroid/location/Location;)V

    return-void
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->handleRotation()V

    return-void
.end method

.method private checkSnapShotEnable()Z
    .locals 2

    .line 402
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 405
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSnapshotInProgress:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isCameraShutterEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method private cleanUpEmptyFile()V
    .locals 5

    .line 1008
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1009
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1010
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1011
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    .line 1012
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Empty video file deleted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private clickCamera(Landroid/view/KeyEvent;)Z
    .locals 0

    .line 988
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 989
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onShutterButtonClick()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private clickVolumeKey(I)Z
    .locals 5

    .line 995
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_volume_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 996
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1001d3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 997
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1001cf

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 998
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 999
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    const/16 v0, 0x18

    if-ne p1, v0, :cond_0

    move v3, v4

    :cond_0
    invoke-virtual {p0, v3}, Lcom/arcsoft/camera/VideoUI;->zoomOnce(Z)V

    return v4

    .line 1001
    :cond_1
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v4

    :cond_2
    return v3
.end method

.method private convertOutputFormatToFileExt(I)Ljava/lang/String;
    .locals 2

    .line 1871
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convertOutputFormatToFileExt: outputFileFormat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const-string p0, ".mp4"

    return-object p0
.end method

.method private createName(J)Ljava/lang/String;
    .locals 1

    .line 1239
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    .line 1240
    new-instance p1, Ljava/text/SimpleDateFormat;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    const p2, 0x7f10023f

    invoke-virtual {p0, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1241
    invoke-virtual {p1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private deleteVideoFile(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 1305
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Deleting video "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1306
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1307
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Could not delete "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private fetchAudioFocus()V
    .locals 3

    .line 1344
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 1345
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnAudioFocusChangeListener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v1, 0x3

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v1, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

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

    .line 1990
    :cond_0
    array-length v1, p1

    .line 1991
    new-array v1, v1, [I

    .line 1992
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_2

    .line 1993
    aget-object v2, p1, v0

    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    .line 1994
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

.method private static getDesiredPreviewSize(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraCapabilities;Landroid/media/CamcorderProfile;Landroid/graphics/Point;)Landroid/graphics/Point;
    .locals 5

    .line 758
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedVideoSizesFunc()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 759
    new-instance p0, Landroid/graphics/Point;

    iget p1, p2, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    iget p2, p2, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-direct {p0, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    return-object p0

    .line 762
    :cond_0
    iget v0, p3, Landroid/graphics/Point;->x:I

    iget p3, p3, Landroid/graphics/Point;->y:I

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 763
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedPreviewSizesFunc()Ljava/util/List;

    move-result-object v0

    .line 764
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getPreferredPreviewSizeForVideoFunc()Lcom/arcsoft/camera2/portability/Size;

    move-result-object p1

    .line 765
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    if-ge v1, p3, :cond_1

    .line 767
    new-instance p1, Lcom/arcsoft/camera2/portability/Size;

    iget p3, p2, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    iget v1, p2, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-direct {p1, p3, v1}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    .line 769
    :cond_1
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p3

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    mul-int/2addr p3, p1

    .line 770
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 772
    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 773
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera2/portability/Size;

    .line 774
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v2

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    mul-int/2addr v2, v1

    if-le v2, p3, :cond_2

    .line 775
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 778
    :cond_3
    iget p1, p2, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    int-to-double v1, p1

    iget p1, p2, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    int-to-double v3, p1

    div-double/2addr v1, v3

    .line 779
    invoke-static {p0, v0, v1, v2}, Lcom/arcsoft/camera/utils/CameraUtils;->getOptimalPreviewSize(Landroid/content/Context;Ljava/util/List;D)Lcom/arcsoft/camera2/portability/Size;

    move-result-object p0

    .line 780
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    if-nez p0, :cond_4

    .line 782
    iget p0, p2, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    iget p2, p2, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-virtual {p1, p0, p2}, Landroid/graphics/Point;->set(II)V

    goto :goto_1

    .line 784
    :cond_4
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p2

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/graphics/Point;->set(II)V

    :goto_1
    return-object p1
.end method

.method private getIntent()Landroid/content/Intent;
    .locals 0

    .line 818
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 820
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private getQuickMotionLabel()Ljava/lang/String;
    .locals 5

    .line 1199
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 1202
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mTimeBetweenTimeLapseFrameCaptureMs:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1203
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030012

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 1205
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v3, 0x7f030013

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    .line 1206
    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_2

    .line 1207
    aget-object v4, p0, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1208
    aget-object p0, v2, v3

    return-object p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method private static getValidSize([I)I
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1977
    :cond_0
    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v0, v1, :cond_2

    .line 1978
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

.method private handleRotation()V
    .locals 4

    .line 2112
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v0

    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDisplayRotation:I

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSwitchingCamera:Z

    if-nez v0, :cond_0

    .line 2114
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->startPreview()V

    .line 2116
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnResumeTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 2117
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/4 v0, 0x4

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_1
    return-void
.end method

.method private handleVolumeKeyUp()Z
    .locals 4

    .line 1035
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_volume_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1036
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1001cf

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1037
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1001d3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1038
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 1039
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onShutterButtonClick()V

    return v3

    .line 1041
    :cond_0
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v3

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private helpStopRecording()V
    .locals 2

    .line 1501
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1502
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setMediaRecorder(Landroid/media/MediaRecorder;)V

    .line 1503
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->setFocusParam()V

    .line 1504
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->lock()V

    .line 1505
    sget-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_SURFACE_TEXTURE_RECORDING:Z

    if-nez v0, :cond_0

    .line 1506
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->stopPreview()V

    .line 1507
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->startPreview()V

    .line 1509
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    :cond_1
    return-void
.end method

.method private initFocusManager()V
    .locals 10

    .line 427
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_0

    .line 428
    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->removeMessages()V

    goto :goto_1

    .line 430
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraFrontFacing()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMirror:Z

    .line 431
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030007

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 432
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    .line 433
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 434
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v5, v0, v3

    .line 435
    invoke-virtual {v1, v5}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->focusModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 437
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 440
    :cond_2
    new-instance v0, Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v5, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    iget-boolean v7, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMirror:Z

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v8

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/VideoUI;->getFocusUI()Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    move-result-object v9

    move-object v2, v0

    move-object v6, p0

    invoke-direct/range {v2 .. v9}, Lcom/arcsoft/camera/FocusOverlayManager;-><init>(Lcom/arcsoft/camera/app/AppController;Ljava/util/List;Lcom/arcsoft/camera2/portability/CameraCapabilities;Lcom/arcsoft/camera/FocusOverlayManager$MyListener;ZLandroid/os/Looper;Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    .line 442
    :goto_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->addCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 443
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/FocusOverlayManager;->updateCapabilities(Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    return-void
.end method

.method private initMaxDuration(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "android.intent.extra.durationLimit"

    .line 696
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 697
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    mul-int/lit16 p1, p1, 0x3e8

    .line 698
    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMaxVideoDuration:I

    goto :goto_0

    .line 700
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getAndroidContext()Landroid/content/Context;

    move-result-object p1

    .line 701
    invoke-static {p1}, Lcom/arcsoft/camera/settings/SettingsUtil;->getMaxVideoDuration(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMaxVideoDuration:I

    :goto_0
    return-void
.end method

.method private initQuality(Landroid/content/Intent;I)I
    .locals 1

    const-string p0, "android.intent.extra.videoQuality"

    .line 684
    invoke-virtual {p1, p0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p2, 0x0

    .line 685
    invoke-virtual {p1, p0, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    if-gtz p0, :cond_0

    return p2

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    return p2
.end method

.method private initializeVideoSnapshot()V
    .locals 0

    return-void
.end method

.method private isVolumeKey(I)Z
    .locals 0

    const/16 p0, 0x19

    if-eq p1, p0, :cond_1

    const/16 p0, 0x18

    if-ne p1, p0, :cond_0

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

.method private static millisecondToTimeString(JZ)Ljava/lang/String;
    .locals 16

    const-wide/16 v0, 0x3e8

    .line 1624
    div-long v2, p0, v0

    const-wide/16 v4, 0x3c

    .line 1625
    div-long v6, v2, v4

    .line 1626
    div-long v8, v6, v4

    mul-long v10, v8, v4

    sub-long v10, v6, v10

    mul-long/2addr v6, v4

    sub-long v4, v2, v6

    .line 1630
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v12, 0x0

    cmp-long v7, v8, v12

    const/16 v12, 0x3a

    const/16 v13, 0x30

    const-wide/16 v14, 0xa

    if-lez v7, :cond_1

    cmp-long v7, v8, v14

    if-gez v7, :cond_0

    .line 1635
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1637
    :cond_0
    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1638
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    cmp-long v7, v10, v14

    if-gez v7, :cond_2

    .line 1643
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1645
    :cond_2
    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1646
    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    cmp-long v7, v4, v14

    if-gez v7, :cond_3

    .line 1650
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1652
    :cond_3
    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_5

    const/16 v4, 0x2e

    .line 1656
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    mul-long/2addr v2, v0

    sub-long v0, p0, v2

    .line 1657
    div-long/2addr v0, v14

    cmp-long v2, v0, v14

    if-gez v2, :cond_4

    .line 1659
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1661
    :cond_4
    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1664
    :cond_5
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private needStopPreview()Z
    .locals 5

    .line 526
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget v0, v0, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v0, v0, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    if-nez v0, :cond_0

    goto :goto_1

    .line 529
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraFrontFacing()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "pref_preview_ratio_front_key"

    goto :goto_0

    :cond_1
    const-string v0, "pref_preview_ratio_back_key"

    .line 530
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v2

    const-string v3, "default_scope"

    invoke-virtual {v2, v3, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 531
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_2

    goto :goto_1

    :cond_2
    const-string v2, ":"

    .line 534
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 535
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 536
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v2, v2, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    mul-int/2addr v3, v2

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget p0, p0, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    mul-int/2addr v0, p0

    if-eq v3, v0, :cond_3

    move v1, v4

    :cond_3
    :goto_1
    return v1
.end method

.method private static overrideImageIds(Landroid/app/Activity;I)[I
    .locals 3

    const/4 v0, 0x0

    .line 2005
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 2006
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result p0

    new-array p0, p0, [I

    const/4 p1, 0x0

    move v1, p1

    .line 2007
    :goto_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 2008
    invoke-virtual {v0, v1, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    aput v2, p0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 2012
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1
    return-object p0

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 2014
    :cond_2
    throw p0
.end method

.method private pauseIntentReview()V
    .locals 0

    return-void
.end method

.method private static pickValidValue([I[I)[I
    .locals 6

    .line 1941
    invoke-static {p1}, Lcom/arcsoft/camera/module/VideoModule;->getValidSize([I)I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    new-array p0, v1, [I

    return-object p0

    .line 1945
    :cond_0
    new-array v0, v0, [I

    .line 1947
    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    .line 1948
    aget v4, p1, v1

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    add-int/lit8 v4, v3, 0x1

    .line 1949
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

    .line 1957
    invoke-static {p1}, Lcom/arcsoft/camera/module/VideoModule;->getValidSize([I)I

    move-result v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    new-array p0, v1, [Ljava/lang/Object;

    return-object p0

    .line 1961
    :cond_0
    new-array v0, v0, [Ljava/lang/Object;

    .line 1963
    array-length v2, p1

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_2

    .line 1964
    aget v4, p1, v1

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    add-int/lit8 v4, v3, 0x1

    .line 1965
    aget-object v5, p0, v1

    aput-object v5, v0, v3

    move v3, v4

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private preJudgeRecordCondition(J)Z
    .locals 2

    const-wide/32 v0, 0x2faf080

    cmp-long p1, p1, v0

    const/4 p2, 0x1

    if-gtz p1, :cond_0

    .line 1517
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Storage issue, ignore the start request"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 1519
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez p1, :cond_1

    .line 1520
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "in storage callback after camera closed"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 1522
    :cond_1
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-eqz p1, :cond_2

    .line 1523
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "in storage callback after module paused"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 1527
    :cond_2
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-eqz p0, :cond_3

    .line 1528
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "in storage callback after recording started"

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    :goto_0
    return p2
.end method

.method private readSupportedFeature()V
    .locals 2

    .line 676
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportFocusArea:Z

    .line 677
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportMeteringArea:Z

    .line 678
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportZoom:Z

    .line 679
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportVideoStabilization:Z

    .line 680
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_SNAPSHOT:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportSnapShot:Z

    .line 681
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportContinuousPicture:Z

    return-void
.end method

.method private readVideoPreferences()V
    .locals 6

    .line 706
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 707
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraFrontFacing()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "pref_video_quality_front_key"

    goto :goto_0

    :cond_0
    const-string v1, "pref_video_quality_back_key"

    :goto_0
    const-string v2, "default_scope"

    .line 708
    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 709
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Selected video quality for \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\' is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 713
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 715
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    :cond_1
    move v0, v1

    .line 719
    :goto_1
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 721
    invoke-direct {p0, v2, v0}, Lcom/arcsoft/camera/module/VideoModule;->initQuality(Landroid/content/Intent;I)I

    move-result v0

    .line 722
    invoke-direct {p0, v2}, Lcom/arcsoft/camera/module/VideoModule;->initMaxDuration(Landroid/content/Intent;)V

    .line 724
    :cond_2
    sget-object v2, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "the record video quality for is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 726
    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v3

    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v4}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v4

    const-string v5, "pref_video_record_timer_key"

    invoke-virtual {v3, v4, v5}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mTimeBetweenTimeLapseFrameCaptureMs:I

    if-eqz v3, :cond_3

    move v3, v1

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 727
    :goto_2
    iput-boolean v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    if-eqz v3, :cond_4

    add-int/lit16 v0, v0, 0x3e8

    .line 733
    :cond_4
    iget v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-static {v3, v0}, Landroid/media/CamcorderProfile;->hasProfile(II)Z

    move-result v3

    if-nez v3, :cond_5

    move v0, v1

    .line 736
    :cond_5
    iget v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-static {v3, v0}, Landroid/media/CamcorderProfile;->get(II)Landroid/media/CamcorderProfile;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    .line 737
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "the record video size for is "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v3, "x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 739
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreferenceRead:Z

    .line 740
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_6

    .line 741
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 742
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/VideoUI;->getPreviewScreenSize()Landroid/graphics/Point;

    move-result-object v0

    .line 743
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getAndroidContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    invoke-static {v1, v3, v4, v0}, Lcom/arcsoft/camera/module/VideoModule;->getDesiredPreviewSize(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraCapabilities;Landroid/media/CamcorderProfile;Landroid/graphics/Point;)Landroid/graphics/Point;

    move-result-object v0

    .line 744
    iget v1, v0, Landroid/graphics/Point;->x:I

    iput v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewW:I

    .line 745
    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewH:I

    .line 746
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    iget v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewW:I

    invoke-virtual {v1, v3, v0}, Lcom/arcsoft/camera/VideoUI;->setPreviewSize(II)V

    .line 747
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mDesiredPreviewW="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewW:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". mDesiredPreviewH="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewH:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method private resizeForPreviewAspectRatio()V
    .locals 2

    .line 752
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewW:I

    int-to-float v0, v0

    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewH:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 753
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/VideoUI;->setAspectRatio(F)V

    return-void
.end method

.method private setCameraParam()V
    .locals 6

    .line 1560
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    new-instance v1, Lcom/arcsoft/camera2/portability/Size;

    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewW:I

    iget v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewH:I

    invoke-direct {v1, v2, v3}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPreviewSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 1569
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportZoom:Z

    if-eqz v0, :cond_0

    .line 1570
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setZoomRatio(F)V

    .line 1571
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateFocusParameters()V

    .line 1573
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersFlashMode()V

    .line 1574
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersWhiteBalance()V

    .line 1575
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersColorEffect()V

    .line 1577
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersAntibanding()V

    .line 1578
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParameterFaceDetection()V

    .line 1579
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersExposureCompensation()V

    .line 1580
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersISO()V

    .line 1581
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersSceneMode()V

    .line 1582
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateShutterSound()V

    .line 1584
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateGridLine()V

    .line 1585
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_recordlocation_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1587
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v0

    .line 1588
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-static {v1, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->setGPSParam(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/location/Location;)V

    goto :goto_0

    .line 1590
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->clearGpsData()V

    .line 1592
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setRecordingHintEnabled(Z)V

    .line 1594
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportVideoStabilization:Z

    if-eqz v0, :cond_2

    .line 1595
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_video_dvs_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 1596
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setVideoStabilization(Z)V

    .line 1599
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getSupportedPhotoSizes()Ljava/util/List;

    move-result-object v0

    .line 1600
    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewW:I

    int-to-double v2, v1

    iget v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mDesiredPreviewH:I

    int-to-double v4, v4

    div-double/2addr v2, v4

    invoke-static {v0, v2, v3, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->getOptimalVideoSnapshotPictureSize(Ljava/util/List;DI)Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    .line 1601
    new-instance v1, Lcom/arcsoft/camera2/portability/Size;

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    .line 1602
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/Size;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1603
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPhotoSize(Lcom/arcsoft/camera2/portability/Size;)Z

    .line 1605
    :cond_3
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Video snapshot size is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1608
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/media/CameraProfile;->getJpegEncodingQualityParameter(II)I

    move-result v0

    .line 1609
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setPhotoJpegCompressionQuality(I)V

    .line 1611
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_4

    .line 1612
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    .line 1615
    sget-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_IS_NEXUS_5:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1616
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    :cond_4
    return-void
.end method

.method private setDisplayOrientation()V
    .locals 2

    .line 790
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mDisplayRotation:I

    .line 791
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v0

    .line 792
    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDisplayRotation:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getPreviewOrientation(I)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDisplayOrientation:I

    .line 795
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    .line 796
    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDisplayRotation:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setDisplayOrientation(I)V

    .line 797
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_1

    .line 798
    iget p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDisplayOrientation:I

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/FocusOverlayManager;->setDisplayOrientation(I)V

    :cond_1
    return-void
.end method

.method private setFlashModeForVideo()V
    .locals 5

    .line 2025
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 2027
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCurrentModuleController()Lcom/arcsoft/camera/module/ModuleController;

    move-result-object v0

    .line 2029
    invoke-interface {v0}, Lcom/arcsoft/camera/module/ModuleController;->getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/hardware/HardwareSpec;->isFlashSupported()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2031
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_flashmode_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2032
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f030006

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 2035
    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_1

    .line 2036
    aget-object v4, v1, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v2, v3

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-gez v2, :cond_2

    .line 2042
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "index<0"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-string v0, "pref_camera_video_flashmode_key"

    const/4 v1, 0x1

    if-le v2, v1, :cond_3

    .line 2045
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->TORCH:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 2046
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2047
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v2

    .line 2048
    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v3

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2052
    :cond_3
    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    .line 2053
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2054
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v2

    .line 2055
    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v3

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private setupIntentFilter()V
    .locals 3

    .line 836
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.MEDIA_EJECT"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "file"

    .line 837
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const-string v1, "android.intent.action.MEDIA_SCANNER_STARTED"

    .line 838
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 839
    new-instance v1, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;-><init>(Lcom/arcsoft/camera/module/VideoModule;Lcom/arcsoft/camera/module/VideoModule$1;)V

    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 840
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private startPreview()V
    .locals 5

    .line 844
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "startPreview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 845
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v1, :cond_0

    return-void

    .line 847
    :cond_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-eqz v1, :cond_1

    return-void

    .line 849
    :cond_1
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreferenceRead:Z

    if-nez v1, :cond_2

    return-void

    .line 851
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v1

    .line 852
    invoke-virtual {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    if-nez v1, :cond_3

    return-void

    .line 856
    :cond_3
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    new-instance v4, Lcom/arcsoft/camera/CameraErrorCallback;

    invoke-direct {v4}, Lcom/arcsoft/camera/CameraErrorCallback;-><init>()V

    invoke-virtual {v2, v3, v4}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V

    .line 857
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    if-eqz v2, :cond_4

    .line 858
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->stopPreview()V

    .line 861
    :cond_4
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setDisplayOrientation()V

    .line 862
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setCameraParam()V

    .line 864
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v2, :cond_5

    .line 865
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    .line 866
    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->getFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    .line 867
    sget-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_VIDEO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-ne v2, v3, :cond_5

    .line 868
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->cancelAutoFocus()V

    .line 872
    :cond_5
    invoke-static {}, Lcom/arcsoft/camera/utils/ApiHelper;->isLOrHigher()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "on L, no one shot callback necessary"

    .line 873
    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    const-string v2, "calling onPreviewReadyToStart to set one shot callback"

    .line 875
    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 876
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->onCameraPreviewReadyToStart()V

    .line 880
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setMediaRecorder(Landroid/media/MediaRecorder;)V

    .line 881
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 883
    new-instance v0, Lcom/arcsoft/camera/module/VideoModule$7;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/module/VideoModule$7;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    .line 889
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v1, v2, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->startPreviewWithCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V

    const/4 v0, 0x1

    .line 890
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 892
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "startPreview failed"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private storeImage([BLandroid/location/Location;)V
    .locals 13

    const-string v0, "storeImage"

    .line 1842
    invoke-static {v0}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->start(Ljava/lang/String;)V

    .line 1843
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 1844
    invoke-static {v4, v5}, Lcom/arcsoft/camera/utils/CameraUtils;->createJpegName(J)Ljava/lang/String;

    move-result-object v3

    .line 1845
    invoke-static {p1}, Lcom/arcsoft/camera/Exif;->getExif([B)Lcom/arcsoft/camera/exif/ExifInterface;

    move-result-object v10

    .line 1846
    invoke-static {v10}, Lcom/arcsoft/camera/Exif;->getOrientation(Lcom/arcsoft/camera/exif/ExifInterface;)I

    move-result v9

    .line 1850
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPhotoSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v1

    .line 1851
    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mJpegRotation:I

    add-int/2addr v2, v9

    rem-int/lit16 v2, v2, 0xb4

    if-nez v2, :cond_0

    .line 1852
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v2

    .line 1853
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v1

    goto :goto_0

    .line 1855
    :cond_0
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v2

    .line 1856
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    :goto_0
    move v8, v1

    move v7, v2

    .line 1859
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v1

    invoke-interface {v1}, Lcom/arcsoft/camera/app/CameraServices;->getMediaSaver()Lcom/arcsoft/camera/app/MediaSaver;

    move-result-object v1

    iget-object v11, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnPhotoSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    iget-object v12, p0, Lcom/arcsoft/camera/module/VideoModule;->mContentResolver:Landroid/content/ContentResolver;

    move-object v2, p1

    move-object v6, p2

    invoke-interface/range {v1 .. v12}, Lcom/arcsoft/camera/app/MediaSaver;->addImageFile([BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    .line 1860
    invoke-static {v0}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->stop(Ljava/lang/String;)J

    return-void
.end method

.method private switchCamera()V
    .locals 2

    .line 1775
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 1779
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Start to switch camera."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1781
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_1

    .line 1782
    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->removeMessages()V

    .line 1785
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->switchCamera()V

    .line 1787
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraFrontFacing()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMirror:Z

    .line 1788
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v1, :cond_2

    .line 1789
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->setMirror(Z)V

    .line 1792
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getZoomValue()F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    .line 1794
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method private takeASnapshot()V
    .locals 8

    .line 368
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_SNAPSHOT:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 370
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "snapshot not supported by hardware"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 373
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->checkSnapShotEnable()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 376
    :cond_1
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientationForPhoto:I

    .line 377
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->isAutoRotateScreenEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 378
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mDisplayRotation:I

    .line 380
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-interface {v1, v2}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v1

    .line 381
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getJpegOrientation(I)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mJpegRotation:I

    .line 382
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setJpegOrientation(I)V

    .line 383
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mJpegRotation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mJpegRotation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 386
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v2

    const-string v3, "default_scope"

    const-string v4, "pref_camera_recordlocation_key"

    invoke-virtual {v2, v3, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 387
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mLocationMgr:Lcom/arcsoft/camera/app/LocationManager;

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v1

    .line 388
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-static {v2, v1}, Lcom/arcsoft/camera/utils/CameraUtils;->setGPSParam(Lcom/arcsoft/camera2/portability/CameraSettings;Landroid/location/Location;)V

    goto :goto_0

    .line 390
    :cond_3
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->clearGpsData()V

    .line 392
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    const-string v2, "Video snapshot start"

    .line 394
    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const-string v0, "snapShot"

    .line 395
    invoke-static {v0}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->start(Ljava/lang/String;)V

    .line 396
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;

    invoke-direct {v7, p0, v1}, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;-><init>(Lcom/arcsoft/camera/module/VideoModule;Landroid/location/Location;)V

    invoke-virtual/range {v2 .. v7}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->takePicture(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;)V

    const/4 v0, 0x1

    .line 397
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSnapshotInProgress:Z

    .line 398
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->setShutterButtonEnabled(Z)V

    return-void
.end method

.method private updateAutoFocusMoveCallback()V
    .locals 2

    .line 413
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_1

    .line 414
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_PICTURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    if-ne v0, v1, :cond_0

    .line 415
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAutoFocusMoveCb:Ljava/lang/Object;

    check-cast p0, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setAutoFocusMoveCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V

    goto :goto_0

    .line 417
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setAutoFocusMoveCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private updateFocusParameters()V
    .locals 3

    .line 1668
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1669
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v2, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_VIDEO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1670
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_VIDEO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    .line 1671
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->CONTINUOUS_VIDEO:Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->overrideFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    goto :goto_0

    .line 1673
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->overrideFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    goto :goto_0

    .line 1676
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/FocusOverlayManager;->overrideFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    .line 1677
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportContinuousPicture:Z

    if-eqz v0, :cond_2

    .line 1678
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->getFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    .line 1679
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportFocusArea:Z

    if-eqz v0, :cond_2

    .line 1680
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v1}, Lcom/arcsoft/camera/FocusOverlayManager;->getFocusAreas()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusAreas(Ljava/util/List;)V

    .line 1685
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateAutoFocusMoveCallback()V

    return-void
.end method

.method private updateParameterFaceDetection()V
    .locals 3

    .line 561
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->isFaceDetectionSupported()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 564
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_face_detection_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 565
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFaceDetection(Z)V

    return-void
.end method

.method private updateParametersAntibanding()V
    .locals 4

    .line 617
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 619
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_anti_flicker_key"

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->antibandingFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object v0

    .line 620
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 621
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setAntibanding(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)V

    :cond_0
    return-void
.end method

.method private updateParametersColorEffect()V
    .locals 4

    .line 2161
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 2163
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_color_effect_key"

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->colorEffectFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object v0

    .line 2164
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2165
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setColorEffect(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)V

    :cond_0
    return-void
.end method

.method private updateParametersExposureCompensation()V
    .locals 3

    .line 570
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->EXPOSURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 573
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 575
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_exposure_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getIntegerWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 576
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMaxExposureCompensationFunc()I

    move-result v1

    .line 577
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getMinExposureCompensationFunc()I

    move-result v2

    if-lt v0, v2, :cond_1

    if-gt v0, v1, :cond_1

    .line 579
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setExposureCompensationIndex(I)V

    goto :goto_0

    .line 581
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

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

.method private updateParametersFlashMode()V
    .locals 4

    .line 2152
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 2154
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_video_flashmode_key"

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->flashModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object v0

    .line 2155
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2156
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFlashMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)V

    :cond_0
    return-void
.end method

.method private updateParametersFocusModeEx()V
    .locals 4

    .line 2179
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v0

    .line 2180
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 2181
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_focusmode_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2182
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->focusModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v0

    .line 2183
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2184
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setFocusMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    :cond_0
    return-void
.end method

.method private updateParametersISO()V
    .locals 4

    .line 608
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 610
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_iso_key"

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->isoFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object v0

    .line 611
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 612
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setISO(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)V

    :cond_0
    return-void
.end method

.method private updateParametersSceneMode()V
    .locals 4

    .line 586
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    if-nez v0, :cond_0

    goto :goto_0

    .line 589
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v0

    .line 590
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v1

    .line 592
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_scenemode_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->sceneModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v0

    .line 593
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 594
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentSceneMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object v1

    if-eq v1, v0, :cond_1

    .line 595
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setSceneMode(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)V

    .line 597
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    .line 598
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 599
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateCapabilitiesForScene()V

    :cond_1
    :goto_0
    return-void
.end method

.method private updateParametersWhiteBalance()V
    .locals 4

    .line 2170
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 2172
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->getStringifierFunc()Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_white_balance_key"

    invoke-virtual {v0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->whiteBalanceFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object v0

    .line 2173
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2174
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setWhiteBalance(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)V

    :cond_0
    return-void
.end method

.method private updateRecordTime()V
    .locals 9

    .line 1535
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-eqz v0, :cond_3

    .line 1536
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 1537
    iget-wide v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecordingStartTime:J

    sub-long/2addr v0, v2

    .line 1539
    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mMaxVideoDuration:I

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    add-int/lit16 v4, v2, -0x2710

    int-to-long v4, v4

    cmp-long v4, v0, v4

    if-ltz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-eqz v4, :cond_1

    const-wide/16 v5, 0x0

    int-to-long v7, v2

    sub-long/2addr v7, v0

    .line 1541
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    const-wide/16 v7, 0x3e7

    add-long/2addr v5, v7

    goto :goto_1

    :cond_1
    move-wide v5, v0

    :goto_1
    const-wide/16 v7, 0x3e8

    .line 1544
    invoke-static {v5, v6, v3}, Lcom/arcsoft/camera/module/VideoModule;->millisecondToTimeString(JZ)Ljava/lang/String;

    move-result-object v2

    .line 1545
    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/VideoUI;->setRecordingTime(Ljava/lang/String;)V

    .line 1547
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecordingTimeCountsDown:Z

    if-eq v4, v2, :cond_2

    .line 1548
    iput-boolean v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecordingTimeCountsDown:Z

    const v2, 0x7f06029f

    .line 1550
    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 1551
    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/VideoUI;->setRecordingTimeTextColor(I)V

    .line 1554
    :cond_2
    rem-long/2addr v0, v7

    sub-long/2addr v7, v0

    .line 1555
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/4 v0, 0x5

    invoke-virtual {p0, v0, v7, v8}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_3
    return-void
.end method

.method private updateShutterSound()V
    .locals 3

    .line 2145
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_0

    .line 2146
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_shutter_sound_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 2147
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->enableShutterSound(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public autoFocus()V
    .locals 2

    .line 1898
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 1900
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAutoFocusCb:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->autoFocus(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;)V

    return-void
.end method

.method public cancelAutoFocus()V
    .locals 1

    .line 1905
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 1907
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->cancelAutoFocus()V

    .line 1908
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->setFocusParam()V

    return-void
.end method

.method public capture()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public captureReturnShowUI()V
    .locals 0

    return-void
.end method

.method protected closePage()V
    .locals 1

    .line 328
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 329
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    :cond_0
    return-void
.end method

.method protected convertOutputFormatToMimeType(I)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x2

    if-ne p1, p0, :cond_0

    const-string p0, "video/mp4"

    return-object p0

    :cond_0
    const-string p0, "video/3gpp"

    return-object p0
.end method

.method protected createVideoFileName(I)V
    .locals 6

    .line 1265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1266
    invoke-direct {p0, v0, v1}, Lcom/arcsoft/camera/module/VideoModule;->createName(J)Ljava/lang/String;

    move-result-object v0

    .line 1267
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/VideoModule;->convertOutputFormatToFileExt(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1268
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/module/VideoModule;->convertOutputFormatToMimeType(I)Ljava/lang/String;

    move-result-object p1

    .line 1269
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/arcsoft/camera/Storage;->DIRECTORY:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x2f

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1270
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1272
    new-instance v4, Landroid/content/ContentValues;

    const/16 v5, 0x9

    invoke-direct {v4, v5}, Landroid/content/ContentValues;-><init>(I)V

    iput-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    const-string v5, "title"

    .line 1273
    invoke-virtual {v4, v5, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1274
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    const-string v4, "_display_name"

    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1275
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    const-string v1, "_data"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1276
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    const-string v1, "mime_type"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1278
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget p1, p1, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    .line 1279
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v0, v0, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    .line 1281
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "height"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1282
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string/jumbo v1, "width"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1283
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v0, v0, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo v0, "x"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v0, v0, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1284
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    const-string v1, "resolution"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1286
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    const-string v0, "default_scope"

    const-string v1, "pref_camera_recordlocation_key"

    .line 1287
    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1288
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mLocationMgr:Lcom/arcsoft/camera/app/LocationManager;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1290
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    .line 1291
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    .line 1292
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "longitude"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 1293
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const-string v1, "latitude"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 1297
    :cond_0
    iput-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    .line 1298
    sget-object p1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New video filename: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method protected doStopVideoRecording()V
    .locals 1

    .line 1488
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    .line 1489
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->stopVideoRecording()Z

    .line 1490
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onStopRecord()V

    return-void
.end method

.method protected enableZoom(Z)V
    .locals 0

    .line 2019
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    if-eqz p0, :cond_0

    .line 2020
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/VideoUI;->enableZoom(Z)V

    :cond_0
    return-void
.end method

.method public exitVideoMode()V
    .locals 1

    .line 1494
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isVideoCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1495
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getLastModeIndex()I

    move-result v0

    .line 1496
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/AppController;->onModeSelected(I)V

    :cond_0
    return-void
.end method

.method public getFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
    .locals 0

    .line 2214
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p0

    return-object p0
.end method

.method public getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;
    .locals 2

    .line 476
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-direct {v0, v1, p0}, Lcom/arcsoft/camera/hardware/HardwareSpecImpl;-><init>(Lcom/arcsoft/camera/app/CameraProvider;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;
    .locals 0

    .line 481
    new-instance p0, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;

    invoke-direct {p0}, Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;-><init>()V

    return-object p0
.end method

.method public hardResetSettings(Lcom/arcsoft/camera/settings/SettingsManager;)V
    .locals 0

    return-void
.end method

.method public init()V
    .locals 7

    .line 308
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    .line 309
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    .line 310
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI;->setOnPageStateChangeListener(Lcom/arcsoft/camera/module/PageStateChangeListener;)V

    .line 311
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    .line 312
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getLocationManager()Lcom/arcsoft/camera/app/LocationManager;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mLocationMgr:Lcom/arcsoft/camera/app/LocationManager;

    .line 313
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mContentResolver:Landroid/content/ContentResolver;

    .line 315
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/BottomBar;->getRecordingTimeView()Landroid/widget/TextView;

    move-result-object v5

    .line 316
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/BottomBar;->getQuickMotionView()Landroid/widget/TextView;

    move-result-object v6

    .line 317
    new-instance v0, Lcom/arcsoft/camera/VideoUI;

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraModuleLayoutRoot()Landroid/widget/FrameLayout;

    move-result-object v4

    move-object v1, v0

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Lcom/arcsoft/camera/VideoUI;-><init>(Landroid/content/Context;Lcom/arcsoft/camera/VideoController;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    .line 318
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->setCameraPreviewStatusListener(Lcom/arcsoft/camera/ui/PreviewStatusListener;)V

    .line 320
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setDisplayOrientation()V

    .line 322
    new-instance v0, Landroid/media/MediaActionSound;

    invoke-direct {v0}, Landroid/media/MediaActionSound;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mNoisemaker:Landroid/media/MediaActionSound;

    const/4 v1, 0x2

    .line 323
    invoke-virtual {v0, v1}, Landroid/media/MediaActionSound;->load(I)V

    .line 324
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mNoisemaker:Landroid/media/MediaActionSound;

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/media/MediaActionSound;->load(I)V

    return-void
.end method

.method protected initMediaRecorderByCamera()V
    .locals 6

    .line 1122
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    .line 1123
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "initMediaRecorderByCamera mCameraDevice is null"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 1126
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initializeRecorder: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1128
    new-instance v1, Landroid/media/MediaRecorder;

    invoke-direct {v1}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    .line 1129
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->unlock()V

    .line 1130
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getCamera()Landroid/hardware/Camera;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setCamera(Landroid/hardware/Camera;)V

    .line 1131
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1001cd

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1132
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pref_video_recording_audio_key"

    invoke-virtual {v2, v3, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1133
    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 1134
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    if-nez v2, :cond_1

    if-nez v1, :cond_1

    .line 1135
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 1138
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    .line 1139
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mMaxVideoDuration:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setMaxDuration(I)V

    .line 1140
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    if-eqz v2, :cond_2

    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 1141
    iget v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mTimeBetweenTimeLapseFrameCaptureMs:I

    int-to-double v4, v4

    div-double/2addr v2, v4

    .line 1142
    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v4, v2, v3}, Landroid/media/MediaRecorder;->setCaptureRate(D)V

    .line 1144
    :cond_2
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->fileFormat:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 1145
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoFrameRate:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    .line 1146
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v4, v4, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    .line 1147
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoBitRate:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    .line 1148
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoCodec:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    .line 1150
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v2, v2, Landroid/media/CamcorderProfile;->quality:I

    const/16 v3, 0x3e8

    if-lt v2, v3, :cond_3

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v2, v2, Landroid/media/CamcorderProfile;->quality:I

    const/16 v3, 0x3ef

    if-gt v2, v3, :cond_3

    const-string v1, "quality"

    .line 1151
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    if-nez v1, :cond_4

    .line 1152
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    if-nez v0, :cond_4

    .line 1153
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioBitRate:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 1154
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioChannels:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 1155
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioSampleRate:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 1156
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioCodec:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 1159
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->setRecordLocation()V

    .line 1161
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v0, v0, Landroid/media/CamcorderProfile;->fileFormat:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/VideoModule;->createVideoFileName(I)V

    .line 1162
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 1164
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getStorageSpaceInBytes()J

    move-result-wide v0

    const-wide/32 v2, 0x2faf080

    sub-long/2addr v0, v2

    .line 1168
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v0, v1}, Landroid/media/MediaRecorder;->setMaxFileSize(J)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1170
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_1
    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 1174
    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    if-eq v1, v2, :cond_7

    .line 1175
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-interface {v1, v2}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v1

    .line 1176
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getSensorOrientation()I

    move-result v1

    .line 1177
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraBackFacing()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1178
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    add-int/2addr v1, v0

    rem-int/lit16 v0, v1, 0x168

    goto :goto_2

    .line 1179
    :cond_5
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraFrontFacing()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1180
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    sub-int/2addr v1, v0

    add-int/lit16 v1, v1, 0x168

    rem-int/lit16 v0, v1, 0x168

    goto :goto_2

    .line 1182
    :cond_6
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "Camera facing is not right"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1185
    :cond_7
    :goto_2
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1, v0}, Landroid/media/MediaRecorder;->setOrientationHint(I)V

    .line 1188
    :try_start_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1194
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, p0}, Landroid/media/MediaRecorder;->setOnInfoListener(Landroid/media/MediaRecorder$OnInfoListener;)V

    .line 1195
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, p0}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    return-void

    :catch_1
    move-exception v0

    .line 1190
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", videoFileName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1191
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->releaseMediaRecorder()V

    .line 1192
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method protected initMediaRecorderBySurface()V
    .locals 6

    .line 1048
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    .line 1049
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "initMediaRecorderBySurface mCameraDevice is null"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 1052
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initializeRecorder: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1054
    new-instance v1, Landroid/media/MediaRecorder;

    invoke-direct {v1}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    .line 1055
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1001cd

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1056
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v3}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pref_video_recording_audio_key"

    invoke-virtual {v2, v3, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1057
    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 1058
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    if-nez v2, :cond_1

    if-nez v1, :cond_1

    .line 1059
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 1061
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    .line 1062
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mMaxVideoDuration:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setMaxDuration(I)V

    .line 1063
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    if-eqz v2, :cond_2

    const-wide v2, 0x408f400000000000L    # 1000.0

    .line 1064
    iget v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mTimeBetweenTimeLapseFrameCaptureMs:I

    int-to-double v4, v4

    div-double/2addr v2, v4

    .line 1065
    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v4, v2, v3}, Landroid/media/MediaRecorder;->setCaptureRate(D)V

    .line 1067
    :cond_2
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->fileFormat:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 1068
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoFrameRate:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    .line 1069
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoFrameWidth:I

    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v4, v4, Landroid/media/CamcorderProfile;->videoFrameHeight:I

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    .line 1070
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoBitRate:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    .line 1071
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v3, v3, Landroid/media/CamcorderProfile;->videoCodec:I

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    .line 1073
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v2, v2, Landroid/media/CamcorderProfile;->quality:I

    const/16 v3, 0x3e8

    if-lt v2, v3, :cond_3

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v2, v2, Landroid/media/CamcorderProfile;->quality:I

    const/16 v3, 0x3ef

    if-gt v2, v3, :cond_3

    const-string v1, "quality"

    .line 1074
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    if-nez v1, :cond_4

    .line 1075
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    if-nez v0, :cond_4

    .line 1076
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioBitRate:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 1077
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioChannels:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 1078
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioSampleRate:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 1079
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v1, v1, Landroid/media/CamcorderProfile;->audioCodec:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 1082
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->setRecordLocation()V

    .line 1084
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v0, v0, Landroid/media/CamcorderProfile;->fileFormat:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/VideoModule;->createVideoFileName(I)V

    .line 1085
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 1087
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getStorageSpaceInBytes()J

    move-result-wide v0

    const-wide/32 v2, 0x2faf080

    sub-long/2addr v0, v2

    .line 1091
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v0, v1}, Landroid/media/MediaRecorder;->setMaxFileSize(J)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 1093
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_1
    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 1097
    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    if-eq v1, v2, :cond_7

    .line 1098
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-interface {v1, v2}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v1

    .line 1099
    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getSensorOrientation()I

    move-result v1

    .line 1100
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraBackFacing()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1101
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    add-int/2addr v1, v0

    rem-int/lit16 v0, v1, 0x168

    goto :goto_2

    .line 1102
    :cond_5
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isCameraFrontFacing()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1103
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    sub-int/2addr v1, v0

    add-int/lit16 v1, v1, 0x168

    rem-int/lit16 v0, v1, 0x168

    goto :goto_2

    .line 1105
    :cond_6
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "Camera facing is not right"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1108
    :cond_7
    :goto_2
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v1, v0}, Landroid/media/MediaRecorder;->setOrientationHint(I)V

    .line 1111
    :try_start_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1117
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, p0}, Landroid/media/MediaRecorder;->setOnInfoListener(Landroid/media/MediaRecorder$OnInfoListener;)V

    .line 1118
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, p0}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    return-void

    :catch_1
    move-exception v0

    .line 1113
    sget-object v1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", videoFileName = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1114
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->releaseMediaRecorder()V

    .line 1115
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method protected isCameraBackFacing()Z
    .locals 1

    .line 447
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isBackCamera()Z

    move-result p0

    return p0
.end method

.method protected isCameraFrontFacing()Z
    .locals 1

    .line 423
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->isFrontCamera()Z

    move-result p0

    return p0
.end method

.method public isRecording()Z
    .locals 0

    .line 1349
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    return p0
.end method

.method public isVideoCaptureIntent()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onBackPressed()Z
    .locals 2

    .line 959
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 960
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 963
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->doStopVideoRecording()V

    .line 964
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    :cond_1
    return v1
.end method

.method public onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 4

    .line 488
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onCameraAvailable<----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p1, :cond_3

    .line 489
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 493
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCurrentCameraId()I

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraId:I

    .line 495
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 496
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCapabilities()Lcom/arcsoft/camera2/portability/CameraCapabilities;

    move-result-object v1

    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    .line 497
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->getSettings()Lcom/arcsoft/camera2/portability/CameraSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    .line 498
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    .line 499
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-static {p1, v1, v2, v3}, Lcom/arcsoft/camera/settings/Keys;->setDefaults(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;Lcom/arcsoft/camera2/portability/CameraSettings;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 500
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setFlashModeForVideo()V

    .line 502
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->readSupportedFeature()V

    .line 503
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->readVideoPreferences()V

    .line 504
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->resizeForPreviewAspectRatio()V

    .line 506
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 507
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->initMediaRecorderBySurface()V

    .line 510
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->initFocusManager()V

    .line 511
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->needStopPreview()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 512
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopPreview()V

    .line 514
    :cond_2
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->startPreview()V

    .line 516
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->initializeVideoSnapshot()V

    .line 518
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/VideoUI;->initializeZoom(Lcom/arcsoft/camera2/portability/CameraSettings;Lcom/arcsoft/camera2/portability/CameraCapabilities;)V

    .line 520
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    const-string p0, "onCameraAvailable---->"

    .line 522
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_0
    const-string p0, "onCameraAvailable returns a null CameraProxy object"

    .line 490
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onCloseCamera()V
    .locals 2

    .line 541
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onCloseCamera"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 542
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v1, :cond_2

    const/4 v0, 0x0

    .line 543
    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setMediaRecorder(Landroid/media/MediaRecorder;)V

    .line 544
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setZoomChangeListener(Landroid/hardware/Camera$OnZoomChangeListener;)V

    .line 545
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v1, v0, v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setErrorCallback(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraErrorCallback;)V

    .line 547
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    .line 548
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 549
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    .line 551
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_1

    .line 552
    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onCameraReleased()V

    .line 554
    :cond_1
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSnapshotInProgress:Z

    goto :goto_0

    :cond_2
    const-string p0, "already stopped."

    .line 556
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onError(Landroid/media/MediaRecorder;II)V
    .locals 2

    .line 1314
    sget-object p1, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MediaRecorder error. what="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". extra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p1, 0x1

    if-ne p1, p2, :cond_0

    .line 1317
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->stopVideoRecording()Z

    .line 1318
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    :cond_0
    return-void
.end method

.method public onInfo(Landroid/media/MediaRecorder;II)V
    .locals 0

    const/16 p1, 0x320

    if-ne p1, p2, :cond_0

    .line 1326
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-eqz p1, :cond_2

    .line 1327
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->doStopVideoRecording()V

    .line 1328
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    goto :goto_0

    :cond_0
    const/16 p1, 0x321

    if-ne p1, p2, :cond_2

    .line 1331
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-eqz p1, :cond_1

    .line 1332
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->doStopVideoRecording()V

    .line 1333
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    .line 1336
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    const p1, 0x7f100240

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 975
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0x1b

    if-eq p1, v1, :cond_4

    const/16 v1, 0x17

    if-ne p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 p2, 0x52

    if-ne p1, p2, :cond_2

    .line 981
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    return p0

    .line 982
    :cond_2
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/VideoModule;->isVolumeKey(I)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 983
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/VideoModule;->clickVolumeKey(I)Z

    move-result p0

    return p0

    :cond_3
    return v0

    .line 979
    :cond_4
    :goto_0
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/module/VideoModule;->clickCamera(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p2, 0x1b

    if-ne p1, p2, :cond_0

    .line 1021
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onShutterButtonClick()V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/16 p2, 0x52

    if-ne p1, p2, :cond_1

    .line 1024
    iget-boolean p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    return p0

    .line 1025
    :cond_1
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/VideoModule;->isVolumeKey(I)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1026
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->isInIntentReview()Z

    move-result p1

    if-nez p1, :cond_2

    .line 1028
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->handleVolumeKeyUp()Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 0

    .line 1765
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setDisplayOrientation()V

    .line 1766
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/VideoUI;->onLayoutOrientationChanged(Z)V

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method

.method public onMemoryStateChanged(I)V
    .locals 0

    .line 1887
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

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
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 455
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    invoke-static {p1, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->roundOrientation(II)I

    move-result v0

    .line 457
    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    if-eq v1, v0, :cond_1

    .line 458
    iput v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientation:I

    :cond_1
    rsub-int p1, p1, 0x168

    .line 461
    rem-int/lit16 p1, p1, 0x168

    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mOrientationForPhoto:I

    return-void
.end method

.method public onPageClosed()V
    .locals 0

    return-void
.end method

.method public onPageOpend()V
    .locals 1

    .line 2068
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 2069
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/VideoUI;->showZoomBar(Z)V

    :cond_0
    return-void
.end method

.method public onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onPreviewInitialDataReceived()V
    .locals 0

    return-void
.end method

.method public onPreviewUIDestroyed()V
    .locals 0

    .line 1882
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->stopPreview()V

    return-void
.end method

.method public onPreviewUIReady()V
    .locals 0

    .line 1877
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->startPreview()V

    return-void
.end method

.method public onProtectiveCurtainClick(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onSettingChanged(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;)V
    .locals 0

    const-string p1, "pref_camera_video_flashmode_key"

    .line 2123
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2124
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersFlashMode()V

    goto :goto_1

    :cond_0
    const-string p1, "pref_white_balance_key"

    .line 2125
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2126
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersWhiteBalance()V

    goto :goto_1

    :cond_1
    const-string p1, "pref_color_effect_key"

    .line 2127
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2128
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersColorEffect()V

    goto :goto_1

    :cond_2
    const-string p1, "pref_video_quality_back_key"

    .line 2129
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "pref_video_quality_front_key"

    .line 2130
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "pref_video_record_timer_key"

    .line 2131
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    const-string p1, "pref_shutter_sound_key"

    .line 2133
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2134
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateShutterSound()V

    goto :goto_1

    :cond_4
    const-string p1, "pref_camera_focusmode_key"

    .line 2135
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2136
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateParametersFocusModeEx()V

    goto :goto_1

    .line 2132
    :cond_5
    :goto_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->readVideoPreferences()V

    .line 2139
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz p1, :cond_7

    .line 2140
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    :cond_7
    return-void
.end method

.method public onSharedPreferenceChanged()V
    .locals 0

    return-void
.end method

.method public onShutterButtonClick()V
    .locals 5

    .line 631
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSwitchingCamera:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPostDelayShuttonClick:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 633
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->closePage()V

    .line 634
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 635
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPostDelayShuttonClick:Z

    .line 636
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 637
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 638
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->onCapturing(Z)V

    .line 641
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->beforeRecording()V

    .line 643
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-eqz v0, :cond_2

    .line 645
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->doStopVideoRecording()V

    goto :goto_0

    .line 647
    :cond_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->startVideoRecording()V

    .line 652
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v2}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/FocusOverlayManager;->onShutterUp(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)V

    if-eqz v0, :cond_3

    .line 661
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    :cond_3
    :goto_1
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
    .locals 1

    .line 334
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz p1, :cond_0

    .line 336
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->printParameters()V

    .line 339
    :cond_0
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz p1, :cond_3

    .line 340
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 341
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->closePage(Z)V

    return-void

    .line 344
    :cond_1
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportFocusArea:Z

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSupportMeteringArea:Z

    if-nez p1, :cond_2

    return-void

    .line 348
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0, p2, p3, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onSingleTapUp(IIZ)V

    :cond_3
    return-void
.end method

.method protected onStartRecord()V
    .locals 3

    .line 1467
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->lockOrientation()V

    .line 1468
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_shutter_sound_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1469
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1470
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mNoisemaker:Landroid/media/MediaActionSound;

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/media/MediaActionSound;->play(I)V

    :cond_0
    return-void
.end method

.method protected onStartRecordFailed()V
    .locals 0

    .line 1484
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->unlockOrientation()V

    return-void
.end method

.method protected onStopRecord()V
    .locals 3

    .line 1476
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->unlockOrientation()V

    .line 1477
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_shutter_sound_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1478
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->isUsingNewApi()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1479
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mNoisemaker:Landroid/media/MediaActionSound;

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/media/MediaActionSound;->play(I)V

    :cond_0
    return-void
.end method

.method protected onVideoPreviewStarted()V
    .locals 4

    .line 897
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 901
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isVideoCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_1

    .line 902
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/VideoModule$8;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/VideoModule$8;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 911
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isVideoCaptureIntent()Z

    move-result v0

    if-nez v0, :cond_3

    .line 912
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getTopBar()Lcom/arcsoft/camera/ui/TopBar;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 914
    iget-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/TopBar;->onCapturing(Z)V

    .line 916
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->beforeRecording()V

    .line 919
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->onCameraPreviewStarted()V

    .line 920
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_4

    .line 921
    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onPreviewStarted()V

    .line 923
    :cond_4
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->enableGlSurfaceView(Z)V

    return-void

    .line 898
    :cond_5
    :goto_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    return-void
.end method

.method protected onVideoPreviewStopped()V
    .locals 0

    return-void
.end method

.method public onZoomChanged(F)V
    .locals 1

    .line 825
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_0

    .line 826
    iput p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    .line 827
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz p1, :cond_0

    .line 828
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    invoke-interface {p1, v0}, Lcom/arcsoft/camera/app/AppController;->backupZoomValue(F)V

    .line 829
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    iget v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->setZoomRatio(F)V

    .line 830
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    :cond_0
    return-void
.end method

.method public pause()V
    .locals 3

    const/4 v0, 0x1

    .line 1714
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    .line 1716
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_0

    .line 1717
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->removeCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 1718
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->removeMessages()V

    .line 1720
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1722
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->doStopVideoRecording()V

    .line 1724
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSnapshotInProgress:Z

    if-eqz v0, :cond_1

    .line 1725
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    .line 1726
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->releaseMediaRecorder()V

    .line 1728
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    goto :goto_0

    .line 1730
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBottomBar()Lcom/arcsoft/camera/ui/BottomBar;

    .line 1731
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->stopPreview()V

    .line 1732
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->releaseMediaRecorder()V

    .line 1735
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_3

    .line 1736
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {v2, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 1737
    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 1740
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1741
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1742
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1743
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSwitchingCamera:Z

    .line 1744
    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreferenceRead:Z

    .line 1745
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraServices;->getMemoryManager()Lcom/arcsoft/camera/app/MemoryManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/MemoryManager;->removeListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V

    .line 1746
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/VideoUI;->onPause()V

    .line 1747
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->pauseIntentReview()V

    return-void
.end method

.method protected releaseMediaRecorder()V
    .locals 2

    .line 1227
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Releasing media recorder."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1228
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1229
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->cleanUpEmptyFile()V

    .line 1230
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 1231
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V

    .line 1232
    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    .line 1234
    :cond_0
    iput-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    return-void
.end method

.method public removeSettingListener()V
    .locals 1

    .line 2193
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 2194
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    return-void
.end method

.method public resetConfirm()V
    .locals 2

    .line 2199
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    .line 2200
    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    .line 2202
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getZoomValue()F

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    .line 2203
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/arcsoft/camera/VideoUI;->isEnableZoom()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2204
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/VideoUI;->updateZoomBar(F)V

    .line 2207
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->readVideoPreferences()V

    .line 2209
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setCameraParam()V

    return-void
.end method

.method public resume()V
    .locals 4

    const/4 v0, 0x0

    .line 1690
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    .line 1692
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setupIntentFilter()V

    .line 1694
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getZoomValue()F

    move-result v1

    iput v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mZoomValue:F

    .line 1696
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/module/VideoModule;->showVideoSnapshotUI(Z)V

    .line 1700
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_0

    .line 1701
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/AppController;->addCameraPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V

    .line 1704
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    if-eqz v0, :cond_1

    .line 1705
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnResumeTime:J

    .line 1706
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1708
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraServices;->getMemoryManager()Lcom/arcsoft/camera/app/MemoryManager;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/MemoryManager;->addListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V

    return-void
.end method

.method public rotateUI(I)V
    .locals 0

    .line 465
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    if-eqz p0, :cond_0

    .line 466
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/VideoUI;->rotateUI(I)V

    :cond_0
    return-void
.end method

.method protected saveVideoFile()V
    .locals 7

    .line 1246
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecordingStartTime:J

    sub-long/2addr v0, v2

    .line 1248
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCaptureTimeLapse:Z

    const-wide/16 v3, 0x3e8

    if-eqz v2, :cond_0

    mul-long/2addr v0, v3

    .line 1249
    iget v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mTimeBetweenTimeLapseFrameCaptureMs:I

    iget-object v5, p0, Lcom/arcsoft/camera/module/VideoModule;->mCamcorderProfile:Landroid/media/CamcorderProfile;

    iget v5, v5, Landroid/media/CamcorderProfile;->videoFrameRate:I

    mul-int/2addr v2, v5

    int-to-long v5, v2

    div-long/2addr v0, v5

    :cond_0
    const-wide/16 v5, 0x0

    cmp-long v2, v5, v0

    if-ltz v2, :cond_1

    .line 1252
    sget-object v2, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Video duration <= 0 : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1254
    :cond_1
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoFileName:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "_size"

    invoke-virtual {v2, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1255
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "duration"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1256
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1257
    div-long v2, v0, v3

    .line 1258
    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "date_modified"

    invoke-virtual {v4, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1259
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "datetaken"

    invoke-virtual {v2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1260
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraServices()Lcom/arcsoft/camera/app/CameraServices;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraServices;->getMediaSaver()Lcom/arcsoft/camera/app/MediaSaver;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoFileName:Ljava/lang/String;

    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoValue:Landroid/content/ContentValues;

    iget-object v3, p0, Lcom/arcsoft/camera/module/VideoModule;->mOnVideoSavedListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    iget-object v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mContentResolver:Landroid/content/ContentResolver;

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/arcsoft/camera/app/MediaSaver;->addVideoFile(Ljava/lang/String;Landroid/content/ContentValues;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V

    const/4 v0, 0x1

    .line 1261
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsWaiting4MediaSaver:Z

    return-void
.end method

.method public setFocusParam()V
    .locals 1

    .line 1928
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-nez v0, :cond_0

    return-void

    .line 1930
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->updateFocusParameters()V

    .line 1931
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->applySettings(Lcom/arcsoft/camera2/portability/CameraSettings;)Z

    return-void
.end method

.method protected setRecordLocation()V
    .locals 4

    .line 1215
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object v0

    const-string v1, "default_scope"

    const-string v2, "pref_camera_recordlocation_key"

    .line 1216
    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1217
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mLocationMgr:Lcom/arcsoft/camera/app/LocationManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/LocationManager;->getCurrentLocation()Landroid/location/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1219
    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    double-to-float v1, v1

    .line 1220
    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    double-to-float v0, v2

    .line 1221
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {p0, v1, v0}, Landroid/media/MediaRecorder;->setLocation(FF)V

    :cond_0
    return-void
.end method

.method protected showVideoSnapshotUI(Z)V
    .locals 2

    .line 1805
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    if-nez v0, :cond_0

    return-void

    .line 1808
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilities:Lcom/arcsoft/camera2/portability/CameraCapabilities;

    sget-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_SNAPSHOT:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraCapabilities;->supports(Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1812
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    xor-int/lit8 p1, p1, 0x1

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    :cond_1
    return-void
.end method

.method public startFaceDetection()V
    .locals 0

    return-void
.end method

.method protected startVideoRecording()V
    .locals 3

    .line 1401
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startVideoRecording: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1402
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1406
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onStartRecord()V

    .line 1408
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/VideoUI;->showFocusUI(Z)V

    .line 1410
    new-instance v0, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/module/VideoModule$StorageUpdateListener;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    .line 1411
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public stopFaceDetection()V
    .locals 0

    return-void
.end method

.method public stopPreview()V
    .locals 2

    .line 937
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    if-eqz v0, :cond_2

    .line 938
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    if-eqz v0, :cond_1

    .line 939
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "stopPreview"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 940
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->setMediaRecorder(Landroid/media/MediaRecorder;)V

    .line 941
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onVideoPreviewStopped()V

    .line 942
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->stopPreview()V

    .line 943
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    if-eqz v0, :cond_0

    .line 944
    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onPreviewStopped()V

    .line 946
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 947
    iput-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mPreviewing:Z

    goto :goto_0

    .line 950
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Skip stopPreview since mCameraDevice is null"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 953
    :cond_2
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Skip stopPreview since it\'s not mPreviewing"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method protected stopVideoRecording()Z
    .locals 7

    .line 1417
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mSnapshotInProgress:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 1418
    sget-object p0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Skip stopVideoRecording since snapshot in progress"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v1

    .line 1421
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "stopVideoRecording"

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1424
    iget-boolean v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 1427
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    .line 1428
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setOnInfoListener(Landroid/media/MediaRecorder$OnInfoListener;)V

    .line 1429
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->stop()V

    .line 1430
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->reset()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1432
    :try_start_1
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    iput-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoFileName:Ljava/lang/String;

    .line 1433
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "stopVideoRecording: current video filename: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/arcsoft/camera/module/VideoModule;->mCurVideoFileName:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    move v2, v1

    move v0, v4

    goto :goto_1

    :catch_0
    move-exception v0

    move v2, v1

    goto :goto_0

    :catch_1
    move-exception v0

    move v2, v4

    .line 1435
    :goto_0
    sget-object v5, Lcom/arcsoft/camera/module/VideoModule;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v6, "stop fail"

    invoke-static {v5, v6, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1436
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoFilename:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/module/VideoModule;->deleteVideoFile(Ljava/lang/String;)V

    move v0, v1

    .line 1439
    :goto_1
    iput-boolean v4, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    .line 1440
    iget-object v5, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v5, v1}, Lcom/arcsoft/camera/app/CameraAppUI;->setGalleryButtonEnabled(Z)V

    .line 1441
    iget-object v5, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    if-eqz v5, :cond_1

    .line 1442
    invoke-virtual {v5, v4, v3}, Lcom/arcsoft/camera/VideoUI;->showRecordingUI(ZLjava/lang/String;)V

    .line 1444
    :cond_1
    iget-object v5, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v5, v4}, Lcom/arcsoft/camera/app/AppController;->enableKeepScreenOn(Z)V

    if-eqz v2, :cond_3

    if-nez v0, :cond_3

    .line 1446
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->saveVideoFile()V

    goto :goto_2

    :cond_2
    move v0, v4

    .line 1449
    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->releaseMediaRecorder()V

    .line 1451
    iget-object v2, p0, Lcom/arcsoft/camera/module/VideoModule;->mVideoUI:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {v2, v1}, Lcom/arcsoft/camera/VideoUI;->showFocusUI(Z)V

    .line 1453
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->isVideoCaptureIntent()Z

    move-result v1

    if-nez v1, :cond_4

    .line 1454
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1, v4}, Lcom/arcsoft/camera/app/CameraAppUI;->onRecording(Z)V

    .line 1456
    :cond_4
    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->getTopBar()Lcom/arcsoft/camera/ui/TopBar;

    move-result-object v1

    invoke-virtual {v1, v4}, Lcom/arcsoft/camera/ui/TopBar;->onCapturing(Z)V

    .line 1458
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->helpStopRecording()V

    .line 1460
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, v3}, Lcom/arcsoft/camera/app/AppController;->updateStorageSpaceAndHint(Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V

    return v0
.end method

.method public unInit()V
    .locals 4

    .line 1752
    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->removeSettingListener()V

    .line 1754
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/VideoModule$9;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/module/VideoModule$9;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public updateCameraOrientation()V
    .locals 2

    .line 809
    iget-boolean v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mIsMediaRecorderRecording:Z

    if-nez v0, :cond_0

    .line 810
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v0

    .line 811
    iget v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mDisplayRotation:I

    if-eq v1, v0, :cond_0

    .line 812
    invoke-direct {p0}, Lcom/arcsoft/camera/module/VideoModule;->setDisplayOrientation()V

    :cond_0
    return-void
.end method

.method protected updateCapabilitiesForScene()V
    .locals 2

    .line 604
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    iget-object v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;->updateCapabilities(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V

    return-void
.end method

.method protected updateGridLine()V
    .locals 0

    .line 2223
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideGridLines()V

    return-void
.end method

.method public updatePreviewAspectRatio(F)V
    .locals 1

    .line 803
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    if-eqz v0, :cond_0

    .line 804
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/AppController;->updateCameraPreviewAspectRatio(F)V

    :cond_0
    return-void
.end method
