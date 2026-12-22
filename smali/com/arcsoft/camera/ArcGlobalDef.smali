.class public Lcom/arcsoft/camera/ArcGlobalDef;
.super Ljava/lang/Object;
.source "ArcGlobalDef.java"


# static fields
.field public static final AEBRAKET_SHOT:I = 0x4

.field public static final BASE_SYS_UI_VISIBILITY:I = 0x701

.field public static final CAMERA_API_TO_USE:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

.field public static CAMERA_IS_LITTLE_MODE:Z = false

.field public static final CAPTURE_MAX_NUM:I = 0x6

.field public static final DEBUG_DIR_PATH:Ljava/lang/String;

.field public static final ENABLE_API1_BURST_CAPTURE:Z = false

.field public static final ENABLE_CAMERA_VIDEO_SWITCH_ANIMATION:Z = true

.field public static final ENABLE_CAPTURE_ASD_HDR:Z = false

.field public static final ENABLE_CAPTURE_HDR_WITH_DELIGHTING:Z = true

.field public static ENABLE_CAPTURE_SUPPORT_NV12:Z = false

.field public static final ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

.field public static final ENABLE_FOCUS:Z = false

.field public static final ENABLE_GALLERY_ANIMATION:Z = false

.field public static final ENABLE_HDR_AUTO_EV:Z = false

.field public static final ENABLE_HDR_DENOISE:Z = false

.field public static final ENABLE_IMAGE_CAPTURE_CALLBACK:Z = true

.field public static final ENABLE_MODE_PAGE_ANIMATION:Z = true

.field public static final ENABLE_PMK_BUFFER_MANAGER:Z = true

.field public static final ENABLE_PMK_SETTING_RESOLUTION:Z = false

.field public static final ENABLE_PREVIEW_DETECT_ASD_FRONT:Z = false

.field public static final ENABLE_PREVIEW_DETECT_GENDER:Z = false

.field public static final ENABLE_PREVIEW_DETECT_VSIGN_CAPTURE:Z = false

.field public static final ENABLE_PREVIEW_NIGHT_HAWK:Z = true

.field public static final ENABLE_ROTATE_UI:Z = true

.field public static final ENABLE_SECURE_GALLERY:Z = true

.field public static final ENABLE_SETTING_ANIMATION:Z = true

.field public static final ENABLE_SINGLE_CAPTURE:Z = false

.field public static final ENCODE_JPEG_QUALITY:I = 0x5a

.field private static final ET_CAPABILITY_LABEL:[Ljava/lang/String;

.field private static final ET_CAPABILITY_VALUE:[J

.field public static final ET_VALUE_10:J = 0x5f5e100L

.field public static final ET_VALUE_100:J = 0x989680L

.field public static final ET_VALUE_120:J = 0x7f2815L

.field public static final ET_VALUE_125:J = 0x7a1200L

.field public static final ET_VALUE_15:J = 0x3f940abL

.field public static final ET_VALUE_150:J = 0x65b9abL

.field public static final ET_VALUE_2:J = 0x1dcd6500L

.field public static final ET_VALUE_20:J = 0x2faf080L

.field public static final ET_VALUE_200:J = 0x4c4b40L

.field public static final ET_VALUE_250:J = 0x3d0900L

.field public static final ET_VALUE_30:J = 0x1fca055L

.field public static final ET_VALUE_33:J = 0x1c9c380L

.field public static final ET_VALUE_4:J = 0xee6b280L

.field public static final ET_VALUE_40:J = 0x17d7840L

.field public static final ET_VALUE_50:J = 0x1312d00L

.field public static final ET_VALUE_6:J = 0x9ef21aaL

.field public static final ET_VALUE_60:J = 0xfe502bL

.field public static final ET_VALUE_8:J = 0x7735940L

.field public static final ET_VALUE_9:J = 0x69f6bc7L

.field public static final ET_VALUE_AUTO:Ljava/lang/String; = "Auto"

.field public static final FOCUS_DISTANCE_VALUE_AUTO:Ljava/lang/String; = "Auto"

.field public static final HDR_DELAY:I = 0x12c

.field public static final HDR_YUV_DUMP_PATH:Ljava/lang/String;

.field private static final ISO_CAPABILITY_VALUE:[I

.field public static final IS_PF43_SERIES:Z = true

.field public static final JPEG_THUMBNAIL_HEIGHT:I = 0xb4

.field public static final JPEG_THUMBNAIL_WIDTH:I = 0xf0

.field private static final NAVIGATION_BAR_SYSTEM_UI_INVISIBILITYE:I = 0x1706

.field public static final NAVIGATION_BAR_SYSTEM_UI_VISIBILITYE:I = 0x700

.field public static final NEW_LINE:Ljava/lang/String; = "\r\n"

.field public static final NORMAL_BURST_SHOT:I = 0x2

.field public static final PHOTO_DIR_PATH:Ljava/lang/String;

.field public static final POSTFIX_NOTE_JPG:Ljava/lang/String; = "_note.jpg"

.field public static final PREFIX_JPG:Ljava/lang/String; = "IMG_"

.field public static final REQUEST_CODE_NOTE:I = 0x1001

.field public static final ROTATE_ANIMATION_DURATION:I = 0x12c

.field public static final SECURE_CAMERA_EXTRA:Ljava/lang/String; = "secure_camera"

.field public static final SHOT_MODE_DIISABLE:I = 0x0

.field public static final SINGLE_SHOT:I = 0x1

.field public static final SUFFIX_JPG:Ljava/lang/String; = ".jpg"

.field public static final SUFFIX_TXT:Ljava/lang/String; = ".txt"

.field public static final SUPPORT_FILTER_RESOLUTION:Z = false

.field public static final USE_OPENGL_FOR_PMK:Z = true

.field public static final WHITE_BALANCE_VALUE_AUTO:Ljava/lang/String; = "Auto"

.field public static final ZSL_AEBRACKET_SHOT:I = 0x6

.field public static final ZSL_BURST_SHOT:I = 0x5

.field public static final ZSL_SINGLE_SHOT:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 11
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->AUTO:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    sput-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->CAMERA_API_TO_USE:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    const/4 v1, 0x0

    .line 15
    sput-boolean v1, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_SUPPORT_NV12:Z

    .line 27
    sget-object v2, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    if-ne v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/arcsoft/hdr/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->HDR_YUV_DUMP_PATH:Ljava/lang/String;

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/DCIM/Camera/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->PHOTO_DIR_PATH:Ljava/lang/String;

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/DCIM/Debug/Capture/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->DEBUG_DIR_PATH:Ljava/lang/String;

    const/16 v0, 0x12

    new-array v0, v0, [I

    .line 104
    fill-array-data v0, :array_0

    sput-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->ISO_CAPABILITY_VALUE:[I

    const/16 v0, 0xf

    new-array v0, v0, [J

    .line 129
    fill-array-data v0, :array_1

    sput-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->ET_CAPABILITY_VALUE:[J

    const-string v2, "1/2"

    const-string v3, "1/4"

    const-string v4, "1/6"

    const-string v5, "1/8"

    const-string v6, "1/9"

    const-string v7, "1/15"

    const-string v8, "1/20"

    const-string v9, "1/30"

    const-string v10, "1/50"

    const-string v11, "1/60"

    const-string v12, "1/120"

    const-string v13, "1/125"

    const-string v14, "1/150"

    const-string v15, "1/200"

    const-string v16, "1/250"

    .line 150
    filled-new-array/range {v2 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->ET_CAPABILITY_LABEL:[Ljava/lang/String;

    .line 176
    sput-boolean v1, Lcom/arcsoft/camera/ArcGlobalDef;->CAMERA_IS_LITTLE_MODE:Z

    return-void

    :array_0
    .array-data 4
        0x64
        0xc8
        0x12c
        0x190
        0x1f4
        0x258
        0x2bc
        0x320
        0x3e8
        0x4b0
        0x578
        0x640
        0x7d0
        0x960
        0xaf0
        0xc80
        0x12c0
        0x1900
    .end array-data

    :array_1
    .array-data 8
        0x1dcd6500
        0xee6b280
        0x9ef21aa
        0x7735940
        0x69f6bc7
        0x3f940ab
        0x2faf080
        0x1fca055
        0x1312d00
        0xfe502b
        0x7f2815
        0x7a1200
        0x65b9ab
        0x4c4b40
        0x3d0900
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getEtCapabilityLable()[Ljava/lang/String;
    .locals 1

    .line 154
    sget-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->ET_CAPABILITY_LABEL:[Ljava/lang/String;

    return-object v0
.end method

.method public static getEtCapabilityValue()[J
    .locals 1

    .line 147
    sget-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->ET_CAPABILITY_VALUE:[J

    return-object v0
.end method

.method public static getISOCapabilityValue()[I
    .locals 1

    .line 107
    sget-object v0, Lcom/arcsoft/camera/ArcGlobalDef;->ISO_CAPABILITY_VALUE:[I

    return-object v0
.end method

.method public static setCameraIsLittleMode(Z)V
    .locals 0

    .line 178
    sput-boolean p0, Lcom/arcsoft/camera/ArcGlobalDef;->CAMERA_IS_LITTLE_MODE:Z

    return-void
.end method
