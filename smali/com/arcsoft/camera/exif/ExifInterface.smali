.class public Lcom/arcsoft/camera/exif/ExifInterface;
.super Ljava/lang/Object;
.source "ExifInterface.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/exif/ExifInterface$GpsSpeedRef;,
        Lcom/arcsoft/camera/exif/ExifInterface$Contrast;,
        Lcom/arcsoft/camera/exif/ExifInterface$GpsAltitudeRef;,
        Lcom/arcsoft/camera/exif/ExifInterface$SubjectDistance;,
        Lcom/arcsoft/camera/exif/ExifInterface$GpsTrackRef;,
        Lcom/arcsoft/camera/exif/ExifInterface$Saturation;,
        Lcom/arcsoft/camera/exif/ExifInterface$SceneType;,
        Lcom/arcsoft/camera/exif/ExifInterface$SensingMethod;,
        Lcom/arcsoft/camera/exif/ExifInterface$FileSource;,
        Lcom/arcsoft/camera/exif/ExifInterface$ComponentsConfiguration;,
        Lcom/arcsoft/camera/exif/ExifInterface$WhiteBalance;,
        Lcom/arcsoft/camera/exif/ExifInterface$ExposureMode;,
        Lcom/arcsoft/camera/exif/ExifInterface$ColorSpace;,
        Lcom/arcsoft/camera/exif/ExifInterface$GpsLongitudeRef;,
        Lcom/arcsoft/camera/exif/ExifInterface$GpsMeasureMode;,
        Lcom/arcsoft/camera/exif/ExifInterface$SceneCapture;,
        Lcom/arcsoft/camera/exif/ExifInterface$GpsStatus;,
        Lcom/arcsoft/camera/exif/ExifInterface$GpsDifferential;,
        Lcom/arcsoft/camera/exif/ExifInterface$LightSource;,
        Lcom/arcsoft/camera/exif/ExifInterface$GpsLatitudeRef;,
        Lcom/arcsoft/camera/exif/ExifInterface$Flash;,
        Lcom/arcsoft/camera/exif/ExifInterface$GainControl;,
        Lcom/arcsoft/camera/exif/ExifInterface$Sharpness;,
        Lcom/arcsoft/camera/exif/ExifInterface$MeteringMode;,
        Lcom/arcsoft/camera/exif/ExifInterface$Orientation;,
        Lcom/arcsoft/camera/exif/ExifInterface$ExposureProgram;,
        Lcom/arcsoft/camera/exif/ExifInterface$Compression;,
        Lcom/arcsoft/camera/exif/ExifInterface$YCbCrPositioning;,
        Lcom/arcsoft/camera/exif/ExifInterface$ResolutionUnit;,
        Lcom/arcsoft/camera/exif/ExifInterface$PlanarConfiguration;,
        Lcom/arcsoft/camera/exif/ExifInterface$PhotometricInterpretation;
    }
.end annotation


# static fields
.field private static final DATETIME_FORMAT_STR:Ljava/lang/String; = "yyyy:MM:dd kk:mm:ss"

.field public static final DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

.field public static final DEFINITION_NULL:I = 0x0

.field public static final EXIF_APERTURE:Lcom/arcsoft/camera/exif/Rational;

.field public static final EXIF_AUTO_WB:I = 0x0

.field public static final EXIF_FOCAL_LENGTH:Lcom/arcsoft/camera/exif/Rational;

.field public static final EXIF_NO_FLASH:I = 0x0

.field public static final EXIF_TAG_APERTURE_VALUE:I

.field public static final EXIF_TAG_ARTIST:I

.field public static final EXIF_TAG_BITS_PER_SAMPLE:I

.field public static final EXIF_TAG_BRIGHTNESS_VALUE:I

.field public static final EXIF_TAG_CFA_PATTERN:I

.field public static final EXIF_TAG_COLOR_SPACE:I

.field public static final EXIF_TAG_COMPONENTS_CONFIGURATION:I

.field public static final EXIF_TAG_COMPRESSED_BITS_PER_PIXEL:I

.field public static final EXIF_TAG_COMPRESSION:I

.field public static final EXIF_TAG_CONTRAST:I

.field public static final EXIF_TAG_COPYRIGHT:I

.field public static final EXIF_TAG_CUSTOM_RENDERED:I

.field public static final EXIF_TAG_DATE_TIME:I

.field public static final EXIF_TAG_DATE_TIME_DIGITIZED:I

.field public static final EXIF_TAG_DATE_TIME_ORIGINAL:I

.field public static final EXIF_TAG_DEVICE_SETTING_DESCRIPTION:I

.field public static final EXIF_TAG_DIGITAL_ZOOM_RATIO:I

.field public static final EXIF_TAG_EXIF_IFD:I

.field public static final EXIF_TAG_EXIF_VERSION:I

.field public static final EXIF_TAG_EXPOSURE_BIAS_VALUE:I

.field public static final EXIF_TAG_EXPOSURE_INDEX:I

.field public static final EXIF_TAG_EXPOSURE_MODE:I

.field public static final EXIF_TAG_EXPOSURE_PROGRAM:I

.field public static final EXIF_TAG_EXPOSURE_TIME:I

.field public static final EXIF_TAG_FILE_SOURCE:I

.field public static final EXIF_TAG_FLASH:I

.field public static final EXIF_TAG_FLASHPIX_VERSION:I

.field public static final EXIF_TAG_FLASH_ENERGY:I

.field public static final EXIF_TAG_FOCAL_LENGTH:I

.field public static final EXIF_TAG_FOCAL_LENGTH_IN_35_MM_FILE:I

.field public static final EXIF_TAG_FOCAL_PLANE_RESOLUTION_UNIT:I

.field public static final EXIF_TAG_FOCAL_PLANE_X_RESOLUTION:I

.field public static final EXIF_TAG_FOCAL_PLANE_Y_RESOLUTION:I

.field public static final EXIF_TAG_F_NUMBER:I

.field public static final EXIF_TAG_GAIN_CONTROL:I

.field public static final EXIF_TAG_GPS_ALTITUDE:I

.field public static final EXIF_TAG_GPS_ALTITUDE_REF:I

.field public static final EXIF_TAG_GPS_AREA_INFORMATION:I

.field public static final EXIF_TAG_GPS_DATE_STAMP:I

.field public static final EXIF_TAG_GPS_DEST_BEARING:I

.field public static final EXIF_TAG_GPS_DEST_BEARING_REF:I

.field public static final EXIF_TAG_GPS_DEST_DISTANCE:I

.field public static final EXIF_TAG_GPS_DEST_DISTANCE_REF:I

.field public static final EXIF_TAG_GPS_DEST_LATITUDE:I

.field public static final EXIF_TAG_GPS_DEST_LATITUDE_REF:I

.field public static final EXIF_TAG_GPS_DEST_LONGITUDE:I

.field public static final EXIF_TAG_GPS_DEST_LONGITUDE_REF:I

.field public static final EXIF_TAG_GPS_DIFFERENTIAL:I

.field public static final EXIF_TAG_GPS_DOP:I

.field public static final EXIF_TAG_GPS_IFD:I

.field public static final EXIF_TAG_GPS_IMG_DIRECTION:I

.field public static final EXIF_TAG_GPS_IMG_DIRECTION_REF:I

.field public static final EXIF_TAG_GPS_LATITUDE:I

.field public static final EXIF_TAG_GPS_LATITUDE_REF:I

.field public static final EXIF_TAG_GPS_LONGITUDE:I

.field public static final EXIF_TAG_GPS_LONGITUDE_REF:I

.field public static final EXIF_TAG_GPS_MAP_DATUM:I

.field public static final EXIF_TAG_GPS_MEASURE_MODE:I

.field public static final EXIF_TAG_GPS_PROCESSING_METHOD:I

.field public static final EXIF_TAG_GPS_SATTELLITES:I

.field public static final EXIF_TAG_GPS_SPEED:I

.field public static final EXIF_TAG_GPS_SPEED_REF:I

.field public static final EXIF_TAG_GPS_STATUS:I

.field public static final EXIF_TAG_GPS_TIME_STAMP:I

.field public static final EXIF_TAG_GPS_TRACK:I

.field public static final EXIF_TAG_GPS_TRACK_REF:I

.field public static final EXIF_TAG_GPS_VERSION_ID:I

.field public static final EXIF_TAG_IMAGE_DESCRIPTION:I

.field public static final EXIF_TAG_IMAGE_LENGTH:I

.field public static final EXIF_TAG_IMAGE_UNIQUE_ID:I

.field public static final EXIF_TAG_IMAGE_WIDTH:I

.field public static final EXIF_TAG_INTEROPERABILITY_IFD:I

.field public static final EXIF_TAG_INTEROPERABILITY_INDEX:I

.field public static final EXIF_TAG_ISO_SPEED_RATINGS:I

.field public static final EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

.field public static final EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

.field public static final EXIF_TAG_LIGHT_SOURCE:I

.field public static final EXIF_TAG_MAKE:I

.field public static final EXIF_TAG_MAKER_NOTE:I

.field public static final EXIF_TAG_MAX_APERTURE_VALUE:I

.field public static final EXIF_TAG_METERING_MODE:I

.field public static final EXIF_TAG_MODEL:I

.field public static final EXIF_TAG_OECF:I

.field public static final EXIF_TAG_ORIENTATION:I

.field public static final EXIF_TAG_PHOTOMETRIC_INTERPRETATION:I

.field public static final EXIF_TAG_PIXEL_X_DIMENSION:I

.field public static final EXIF_TAG_PIXEL_Y_DIMENSION:I

.field public static final EXIF_TAG_PLANAR_CONFIGURATION:I

.field public static final EXIF_TAG_PRIMARY_CHROMATICITIES:I

.field public static final EXIF_TAG_REFERENCE_BLACK_WHITE:I

.field public static final EXIF_TAG_RELATED_SOUND_FILE:I

.field public static final EXIF_TAG_RESOLUTION_UNIT:I

.field public static final EXIF_TAG_ROWS_PER_STRIP:I

.field public static final EXIF_TAG_SAMPLES_PER_PIXEL:I

.field public static final EXIF_TAG_SATURATION:I

.field public static final EXIF_TAG_SCENE_CAPTURE_TYPE:I

.field public static final EXIF_TAG_SCENE_TYPE:I

.field public static final EXIF_TAG_SENSING_METHOD:I

.field public static final EXIF_TAG_SHARPNESS:I

.field public static final EXIF_TAG_SHUTTER_SPEED_VALUE:I

.field public static final EXIF_TAG_SOFTWARE:I

.field public static final EXIF_TAG_SPATIAL_FREQUENCY_RESPONSE:I

.field public static final EXIF_TAG_SPECTRAL_SENSITIVITY:I

.field public static final EXIF_TAG_STRIP_BYTE_COUNTS:I

.field public static final EXIF_TAG_STRIP_OFFSETS:I

.field public static final EXIF_TAG_SUBJECT_AREA:I

.field public static final EXIF_TAG_SUBJECT_DISTANCE:I

.field public static final EXIF_TAG_SUBJECT_DISTANCE_RANGE:I

.field public static final EXIF_TAG_SUBJECT_LOCATION:I

.field public static final EXIF_TAG_SUB_SEC_TIME:I

.field public static final EXIF_TAG_SUB_SEC_TIME_DIGITIZED:I

.field public static final EXIF_TAG_SUB_SEC_TIME_ORIGINAL:I

.field public static final EXIF_TAG_TRANSFER_FUNCTION:I

.field public static final EXIF_TAG_USER_COMMENT:I

.field public static final EXIF_TAG_WHITE_BALANCE:I

.field public static final EXIF_TAG_WHITE_POINT:I

.field public static final EXIF_TAG_X_RESOLUTION:I

.field public static final EXIF_TAG_Y_CB_CR_COEFFICIENTS:I

.field public static final EXIF_TAG_Y_CB_CR_POSITIONING:I

.field public static final EXIF_TAG_Y_CB_CR_SUB_SAMPLING:I

.field public static final EXIF_TAG_Y_RESOLUTION:I

.field private static final GPS_DATE_FORMAT_STR:Ljava/lang/String; = "yyyy:MM:dd"

.field public static final IFD_NULL:I = -0x1

.field private static final NULL_ARGUMENT_STRING:Ljava/lang/String; = "Argument is null"

.field public static final TAG_NULL:I = -0x1

.field protected static sBannedDefines:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation
.end field

.field private static sOffSetExifTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mData:Lcom/arcsoft/camera/exif/ExifData;

.field private final mDateTimeStampFormat:Ljava/text/DateFormat;

.field private mExifTagInfo:Landroid/util/SparseIntArray;

.field private final mGPSDateStampFormat:Ljava/text/DateFormat;

.field private final mGPSTimeStampCalendar:Ljava/util/Calendar;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 36
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    .line 37
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sBannedDefines:Ljava/util/Set;

    .line 45
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    sput-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

    .line 57
    new-instance v0, Lcom/arcsoft/camera/exif/Rational;

    const-wide/16 v1, 0x7

    const-wide/16 v3, 0x2

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_FOCAL_LENGTH:Lcom/arcsoft/camera/exif/Rational;

    .line 58
    new-instance v0, Lcom/arcsoft/camera/exif/Rational;

    const-wide/16 v1, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_APERTURE:Lcom/arcsoft/camera/exif/Rational;

    const/4 v0, 0x2

    const/16 v1, -0x6000

    .line 64
    invoke-static {v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v1

    sput v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FLASHPIX_VERSION:I

    const/16 v1, -0x5fff

    .line 65
    invoke-static {v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v1

    sput v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COLOR_SPACE:I

    const/16 v1, -0x5ffe

    .line 66
    invoke-static {v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v1

    sput v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PIXEL_X_DIMENSION:I

    const/16 v1, -0x5ffd

    .line 67
    invoke-static {v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v1

    sput v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PIXEL_Y_DIMENSION:I

    const/16 v1, -0x5ffc

    .line 68
    invoke-static {v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v1

    sput v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_RELATED_SOUND_FILE:I

    const/16 v1, -0x5ffb

    .line 69
    invoke-static {v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v1

    sput v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_IFD:I

    const/16 v2, -0x5df5

    .line 70
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FLASH_ENERGY:I

    const/16 v2, -0x5df4

    .line 71
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SPATIAL_FREQUENCY_RESPONSE:I

    const/16 v2, -0x5df2

    .line 72
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_PLANE_X_RESOLUTION:I

    const/16 v2, -0x5df1

    .line 73
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_PLANE_Y_RESOLUTION:I

    const/16 v2, -0x5df0

    .line 74
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_PLANE_RESOLUTION_UNIT:I

    const/16 v2, -0x5dec

    .line 75
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_LOCATION:I

    const/16 v2, -0x5deb

    .line 76
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_INDEX:I

    const/16 v2, -0x5de9

    .line 77
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SENSING_METHOD:I

    const/16 v2, -0x5d00

    .line 78
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FILE_SOURCE:I

    const/16 v2, -0x5cff

    .line 79
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SCENE_TYPE:I

    const/16 v2, -0x5cfe

    .line 80
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_CFA_PATTERN:I

    const/16 v2, -0x5bff

    .line 81
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_CUSTOM_RENDERED:I

    const/16 v2, -0x5bfe

    .line 82
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_MODE:I

    const/16 v2, -0x5bfd

    .line 83
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_WHITE_BALANCE:I

    const/16 v2, -0x5bfc

    .line 84
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DIGITAL_ZOOM_RATIO:I

    const/16 v2, -0x5bfb

    .line 85
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_LENGTH_IN_35_MM_FILE:I

    const/16 v2, -0x5bfa

    .line 86
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SCENE_CAPTURE_TYPE:I

    const/16 v2, -0x5bf9

    .line 87
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GAIN_CONTROL:I

    const/16 v2, -0x5bf8

    .line 88
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_CONTRAST:I

    const/16 v2, -0x5bf7

    .line 89
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SATURATION:I

    const/16 v2, -0x5bf6

    .line 90
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SHARPNESS:I

    const/16 v2, -0x5bf5

    .line 91
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DEVICE_SETTING_DESCRIPTION:I

    const/16 v2, -0x5bf4

    .line 92
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_DISTANCE_RANGE:I

    const/16 v2, -0x5be0

    .line 93
    invoke-static {v0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_UNIQUE_ID:I

    const/4 v2, 0x0

    const/16 v3, 0x100

    .line 95
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_WIDTH:I

    const/16 v3, 0x101

    .line 96
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_LENGTH:I

    const/16 v3, 0x102

    .line 97
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_BITS_PER_SAMPLE:I

    const/16 v3, 0x103

    .line 98
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COMPRESSION:I

    const/16 v3, 0x106

    .line 99
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PHOTOMETRIC_INTERPRETATION:I

    const/16 v3, 0x10e

    .line 100
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_DESCRIPTION:I

    const/16 v3, 0x10f

    .line 101
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MAKE:I

    const/16 v3, 0x110

    .line 102
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MODEL:I

    const/16 v3, 0x111

    .line 103
    invoke-static {v2, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v3

    sput v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    const/16 v4, 0x112

    .line 104
    invoke-static {v2, v4}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v4

    sput v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ORIENTATION:I

    const/16 v4, 0x115

    .line 105
    invoke-static {v2, v4}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v4

    sput v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SAMPLES_PER_PIXEL:I

    const/16 v4, 0x116

    .line 106
    invoke-static {v2, v4}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v4

    sput v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ROWS_PER_STRIP:I

    const/16 v4, 0x117

    .line 107
    invoke-static {v2, v4}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v4

    sput v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_BYTE_COUNTS:I

    const/16 v5, 0x11a

    .line 108
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_X_RESOLUTION:I

    const/16 v5, 0x11b

    .line 109
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_RESOLUTION:I

    const/16 v5, 0x11c

    .line 110
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PLANAR_CONFIGURATION:I

    const/16 v5, 0x128

    .line 111
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_RESOLUTION_UNIT:I

    const/16 v5, 0x12d

    .line 112
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_TRANSFER_FUNCTION:I

    const/16 v5, 0x131

    .line 113
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SOFTWARE:I

    const/16 v5, 0x132

    .line 114
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME:I

    const/16 v5, 0x13b

    .line 115
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ARTIST:I

    const/16 v5, 0x13e

    .line 116
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_WHITE_POINT:I

    const/16 v5, 0x13f

    .line 117
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PRIMARY_CHROMATICITIES:I

    const/16 v5, 0x211

    .line 118
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_CB_CR_COEFFICIENTS:I

    const/16 v5, 0x212

    .line 119
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_CB_CR_SUB_SAMPLING:I

    const/16 v5, 0x213

    .line 120
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_CB_CR_POSITIONING:I

    const/16 v5, 0x214

    .line 121
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_REFERENCE_BLACK_WHITE:I

    const/16 v5, -0x7d68

    .line 122
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COPYRIGHT:I

    const/16 v5, -0x7897

    .line 123
    invoke-static {v2, v5}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v5

    sput v5, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_IFD:I

    const/16 v6, -0x77db

    .line 124
    invoke-static {v2, v6}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v6

    sput v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IFD:I

    const/4 v7, 0x1

    const/16 v8, 0x201

    .line 126
    invoke-static {v7, v8}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v8

    sput v8, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    const/16 v9, 0x202

    .line 127
    invoke-static {v7, v9}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v9

    sput v9, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    const/16 v10, -0x7d66

    .line 129
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_TIME:I

    const/16 v10, -0x7d63

    .line 130
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_F_NUMBER:I

    const/16 v10, -0x77de

    .line 131
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_PROGRAM:I

    const/16 v10, -0x77dc

    .line 132
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SPECTRAL_SENSITIVITY:I

    const/16 v10, -0x77d9

    .line 133
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ISO_SPEED_RATINGS:I

    const/16 v10, -0x77d8

    .line 134
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_OECF:I

    const/16 v10, -0x7000

    .line 135
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_VERSION:I

    const/16 v10, -0x6ffd

    .line 136
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME_ORIGINAL:I

    const/16 v10, -0x6ffc

    .line 137
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME_DIGITIZED:I

    const/16 v10, -0x6eff

    .line 138
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COMPONENTS_CONFIGURATION:I

    const/16 v10, -0x6efe

    .line 139
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COMPRESSED_BITS_PER_PIXEL:I

    const/16 v10, -0x6dff

    .line 140
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SHUTTER_SPEED_VALUE:I

    const/16 v10, -0x6dfe

    .line 141
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_APERTURE_VALUE:I

    const/16 v10, -0x6dfd

    .line 142
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_BRIGHTNESS_VALUE:I

    const/16 v10, -0x6dfc

    .line 143
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_BIAS_VALUE:I

    const/16 v10, -0x6dfb

    .line 144
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MAX_APERTURE_VALUE:I

    const/16 v10, -0x6dfa

    .line 145
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_DISTANCE:I

    const/16 v10, -0x6df9

    .line 146
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_METERING_MODE:I

    const/16 v10, -0x6df8

    .line 147
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_LIGHT_SOURCE:I

    const/16 v10, -0x6df7

    .line 148
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FLASH:I

    const/16 v10, -0x6df6

    .line 149
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_LENGTH:I

    const/16 v10, -0x6dec

    .line 150
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_AREA:I

    const/16 v10, -0x6d84

    .line 151
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MAKER_NOTE:I

    const/16 v10, -0x6d7a

    .line 152
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_USER_COMMENT:I

    const/16 v10, -0x6d70

    .line 153
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUB_SEC_TIME:I

    const/16 v10, -0x6d6f

    .line 154
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUB_SEC_TIME_ORIGINAL:I

    const/16 v10, -0x6d6e

    .line 155
    invoke-static {v0, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v10

    sput v10, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUB_SEC_TIME_DIGITIZED:I

    const/4 v10, 0x4

    .line 157
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_VERSION_ID:I

    .line 158
    invoke-static {v10, v7}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE_REF:I

    .line 159
    invoke-static {v10, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE:I

    const/4 v0, 0x3

    .line 160
    invoke-static {v10, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE_REF:I

    .line 161
    invoke-static {v10, v10}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE:I

    const/4 v2, 0x5

    .line 162
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_ALTITUDE_REF:I

    const/4 v2, 0x6

    .line 163
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_ALTITUDE:I

    const/4 v2, 0x7

    .line 164
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_TIME_STAMP:I

    const/16 v2, 0x8

    .line 165
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_SATTELLITES:I

    const/16 v2, 0x9

    .line 166
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_STATUS:I

    const/16 v2, 0xa

    .line 167
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_MEASURE_MODE:I

    const/16 v2, 0xb

    .line 168
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DOP:I

    const/16 v2, 0xc

    .line 169
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_SPEED_REF:I

    const/16 v2, 0xd

    .line 170
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_SPEED:I

    const/16 v2, 0xe

    .line 171
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_TRACK_REF:I

    const/16 v2, 0xf

    .line 172
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_TRACK:I

    const/16 v2, 0x10

    .line 173
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IMG_DIRECTION_REF:I

    const/16 v2, 0x11

    .line 174
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IMG_DIRECTION:I

    const/16 v2, 0x12

    .line 175
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_MAP_DATUM:I

    const/16 v2, 0x13

    .line 176
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_LATITUDE_REF:I

    const/16 v2, 0x14

    .line 177
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_LATITUDE:I

    const/16 v2, 0x15

    .line 178
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_LONGITUDE_REF:I

    const/16 v2, 0x16

    .line 179
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_LONGITUDE:I

    const/16 v2, 0x17

    .line 180
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_BEARING_REF:I

    const/16 v2, 0x18

    .line 181
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_BEARING:I

    const/16 v2, 0x19

    .line 182
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_DISTANCE_REF:I

    const/16 v2, 0x1a

    .line 183
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_DISTANCE:I

    const/16 v2, 0x1b

    .line 184
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_PROCESSING_METHOD:I

    const/16 v2, 0x1c

    .line 185
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_AREA_INFORMATION:I

    const/16 v2, 0x1d

    .line 186
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DATE_STAMP:I

    const/16 v2, 0x1e

    .line 187
    invoke-static {v10, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v2

    sput v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DIFFERENTIAL:I

    .line 189
    invoke-static {v0, v7}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_INDEX:I

    .line 201
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    invoke-static {v6}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v2

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 202
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    invoke-static {v5}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v2

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 203
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    invoke-static {v8}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v2

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 204
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 205
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 273
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sBannedDefines:Ljava/util/Set;

    const/4 v1, -0x1

    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 274
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sBannedDefines:Ljava/util/Set;

    invoke-static {v9}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 275
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sBannedDefines:Ljava/util/Set;

    invoke-static {v4}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy:MM:dd kk:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mDateTimeStampFormat:Ljava/text/DateFormat;

    const-string v0, "UTC"

    .line 41
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mGPSTimeStampCalendar:Ljava/util/Calendar;

    .line 44
    new-instance v1, Lcom/arcsoft/camera/exif/ExifData;

    sget-object v2, Lcom/arcsoft/camera/exif/ExifInterface;->DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/exif/ExifData;-><init>(Ljava/nio/ByteOrder;)V

    iput-object v1, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    .line 52
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v2, "yyyy:MM:dd"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mGPSDateStampFormat:Ljava/text/DateFormat;

    const/4 v2, 0x0

    .line 53
    iput-object v2, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    .line 192
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    return-void
.end method

.method public static TagConstant(IS)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p1, v0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, p1

    return p0
.end method

.method protected static closeSilently(Ljava/io/Closeable;)V
    .locals 2

    if-eqz p0, :cond_0

    .line 864
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 866
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ExifInterface"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public static convertLatOrLongToDouble([Lcom/arcsoft/camera/exif/Rational;Ljava/lang/String;)D
    .locals 8

    const/4 v0, 0x2

    .line 371
    :try_start_0
    aget-object v0, p0, v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/Rational;->toDouble()D

    move-result-wide v0

    const/4 v2, 0x1

    .line 372
    aget-object v2, p0, v2

    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->toDouble()D

    move-result-wide v2

    const/4 v4, 0x0

    .line 373
    aget-object p0, p0, v4

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/Rational;->toDouble()D

    move-result-wide v4

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    div-double/2addr v2, v6

    add-double/2addr v4, v2

    const-wide v2, 0x40ac200000000000L    # 3600.0

    div-double/2addr v0, v2

    add-double/2addr v4, v0

    const-string p0, "S"

    .line 375
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "W"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    return-wide v4

    :cond_1
    :goto_0
    neg-double p0, v4

    return-wide p0

    .line 380
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private doExifStreamIO(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 p0, 0x400

    new-array v0, p0, [B

    const/4 v1, 0x0

    .line 1013
    invoke-virtual {p1, v0, v1, p0}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    :goto_0
    const/4 v3, -0x1

    if-eq v3, v2, :cond_0

    .line 1015
    invoke-virtual {p2, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 1016
    invoke-virtual {p1, v0, v1, p0}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected static getAllowedIfdFlagsFromInfo(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x18

    return p0
.end method

.method protected static getAllowedIfdsFromInfo(I)[I
    .locals 6

    .line 1032
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getAllowedIfdFlagsFromInfo(I)I

    move-result p0

    .line 1033
    invoke-static {}, Lcom/arcsoft/camera/exif/IfdData;->getIfds()[I

    move-result-object v0

    .line 1034
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_1

    shr-int v4, p0, v3

    const/4 v5, 0x1

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_0

    .line 1038
    aget v4, v0, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1041
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    .line 1042
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    .line 1043
    new-array p0, p0, [I

    .line 1045
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v3, v2, 0x1

    .line 1046
    aput v1, p0, v2

    move v2, v3

    goto :goto_1

    :cond_2
    return-object p0

    :cond_3
    new-array p0, v2, [I

    return-object p0
.end method

.method protected static getComponentCountFromInfo(I)I
    .locals 1

    const v0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static getExifTagKey(I)S
    .locals 0

    int-to-short p0, p0

    return p0
.end method

.method protected static getFlagsFromAllowedIfds([I)I
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1202
    :cond_0
    array-length v1, p0

    if-nez v1, :cond_1

    return v0

    .line 1205
    :cond_1
    invoke-static {}, Lcom/arcsoft/camera/exif/IfdData;->getIfds()[I

    move-result-object v1

    move v2, v0

    move v3, v2

    :goto_0
    const/4 v4, 0x5

    if-ge v2, v4, :cond_4

    .line 1207
    array-length v4, p0

    move v5, v0

    :goto_1
    if-ge v5, v4, :cond_3

    aget v6, p0, v5

    .line 1208
    aget v7, v1, v2

    if-ne v7, v6, :cond_2

    const/4 v4, 0x1

    shl-int/2addr v4, v2

    or-int/2addr v3, v4

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v3
.end method

.method public static getIfd(I)I
    .locals 0

    ushr-int/lit8 p0, p0, 0x10

    return p0
.end method

.method public static getOrientationValueForRotation(I)S
    .locals 1

    .line 843
    rem-int/lit16 p0, p0, 0x168

    :goto_0
    if-gez p0, :cond_0

    add-int/lit16 p0, p0, 0x168

    goto :goto_0

    .line 847
    :cond_0
    div-int/lit8 p0, p0, 0x5a

    const/4 v0, 0x1

    if-ge p0, v0, :cond_1

    return v0

    :cond_1
    const/4 v0, 0x2

    if-ge p0, v0, :cond_2

    const/4 p0, 0x6

    return p0

    :cond_2
    const/4 v0, 0x3

    if-ge p0, v0, :cond_3

    return v0

    :cond_3
    const/16 p0, 0x8

    return p0
.end method

.method public static getRotationForOrientationValue(S)I
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x6

    if-ne p0, v1, :cond_1

    const/16 p0, 0x5a

    return p0

    :cond_1
    const/4 v1, 0x3

    if-ne p0, v1, :cond_2

    const/16 p0, 0xb4

    return p0

    :cond_2
    const/16 v1, 0x8

    if-ne p0, v1, :cond_3

    const/16 p0, 0x10e

    return p0

    :cond_3
    return v0
.end method

.method protected static getTypeFromInfo(I)S
    .locals 0

    shr-int/lit8 p0, p0, 0x10

    and-int/lit16 p0, p0, 0xff

    int-to-short p0, p0

    return p0
.end method

.method private initTagInfo()V
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 1055
    fill-array-data v2, :array_0

    .line 1056
    invoke-static {v2}, Lcom/arcsoft/camera/exif/ExifInterface;->getFlagsFromAllowedIfds([I)I

    move-result v2

    shl-int/lit8 v2, v2, 0x18

    .line 1057
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PHOTOMETRIC_INTERPRETATION:I

    const/high16 v5, 0x30000

    or-int v6, v2, v5

    or-int/lit8 v7, v6, 0x1

    invoke-virtual {v3, v4, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1058
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_CB_CR_SUB_SAMPLING:I

    or-int/lit8 v8, v6, 0x2

    invoke-virtual {v3, v4, v8}, Landroid/util/SparseIntArray;->put(II)V

    .line 1059
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_CB_CR_POSITIONING:I

    invoke-virtual {v3, v4, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1060
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MAKE:I

    const/high16 v8, 0x20000

    or-int v9, v2, v8

    or-int/lit8 v10, v9, 0x0

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1061
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ORIENTATION:I

    invoke-virtual {v3, v11, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1062
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_LENGTH:I

    const/high16 v12, 0x40000

    or-int v13, v2, v12

    or-int/lit8 v14, v13, 0x1

    invoke-virtual {v3, v11, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1063
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_WIDTH:I

    invoke-virtual {v3, v11, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1064
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COMPRESSION:I

    invoke-virtual {v3, v11, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1065
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_BITS_PER_SAMPLE:I

    or-int/lit8 v15, v6, 0x3

    invoke-virtual {v3, v11, v15}, Landroid/util/SparseIntArray;->put(II)V

    .line 1066
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SAMPLES_PER_PIXEL:I

    invoke-virtual {v3, v11, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1067
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PLANAR_CONFIGURATION:I

    invoke-virtual {v3, v11, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1068
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_X_RESOLUTION:I

    const/high16 v15, 0x50000

    or-int/2addr v2, v15

    or-int/lit8 v8, v2, 0x1

    invoke-virtual {v3, v11, v8}, Landroid/util/SparseIntArray;->put(II)V

    .line 1069
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v11, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_RESOLUTION:I

    invoke-virtual {v3, v11, v8}, Landroid/util/SparseIntArray;->put(II)V

    .line 1070
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v8, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_RESOLUTION_UNIT:I

    invoke-virtual {v3, v8, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1071
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v7, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_OFFSETS:I

    const/4 v8, 0x0

    or-int/lit8 v11, v13, 0x0

    invoke-virtual {v3, v7, v11}, Landroid/util/SparseIntArray;->put(II)V

    .line 1072
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v7, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ROWS_PER_STRIP:I

    invoke-virtual {v3, v7, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1073
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v7, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_STRIP_BYTE_COUNTS:I

    invoke-virtual {v3, v7, v11}, Landroid/util/SparseIntArray;->put(II)V

    .line 1074
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v7, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_TRANSFER_FUNCTION:I

    or-int/lit16 v6, v6, 0x300

    invoke-virtual {v3, v7, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1075
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_WHITE_POINT:I

    or-int/lit8 v7, v2, 0x2

    invoke-virtual {v3, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1076
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PRIMARY_CHROMATICITIES:I

    or-int/lit8 v7, v2, 0x6

    invoke-virtual {v3, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1077
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_Y_CB_CR_COEFFICIENTS:I

    const/4 v11, 0x3

    or-int/2addr v2, v11

    invoke-virtual {v3, v6, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1078
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_REFERENCE_BLACK_WHITE:I

    invoke-virtual {v2, v3, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1079
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME:I

    or-int/lit8 v6, v9, 0x14

    invoke-virtual {v2, v3, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1080
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_DESCRIPTION:I

    invoke-virtual {v2, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1081
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1082
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MODEL:I

    invoke-virtual {v2, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1083
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SOFTWARE:I

    invoke-virtual {v2, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1084
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ARTIST:I

    invoke-virtual {v2, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1085
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COPYRIGHT:I

    invoke-virtual {v2, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1086
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_IFD:I

    invoke-virtual {v2, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1087
    iget-object v2, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IFD:I

    invoke-virtual {v2, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v2, 0x1

    new-array v3, v2, [I

    aput v2, v3, v8

    .line 1090
    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->getFlagsFromAllowedIfds([I)I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    .line 1091
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT:I

    or-int/2addr v3, v12

    or-int/2addr v3, v2

    invoke-virtual {v4, v6, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 1092
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_JPEG_INTERCHANGE_FORMAT_LENGTH:I

    invoke-virtual {v4, v6, v3}, Landroid/util/SparseIntArray;->put(II)V

    new-array v3, v2, [I

    aput v1, v3, v8

    .line 1095
    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->getFlagsFromAllowedIfds([I)I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    .line 1096
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXIF_VERSION:I

    const/high16 v7, 0x70000

    or-int v9, v3, v7

    or-int/lit8 v10, v9, 0x4

    invoke-virtual {v4, v6, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1097
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FLASHPIX_VERSION:I

    invoke-virtual {v4, v6, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1098
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COLOR_SPACE:I

    or-int v13, v3, v5

    or-int/lit8 v14, v13, 0x1

    invoke-virtual {v4, v6, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1099
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COMPONENTS_CONFIGURATION:I

    invoke-virtual {v4, v6, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1100
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_COMPRESSED_BITS_PER_PIXEL:I

    or-int v10, v3, v15

    or-int/2addr v10, v2

    invoke-virtual {v4, v6, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1101
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PIXEL_X_DIMENSION:I

    or-int/2addr v12, v3

    or-int/2addr v12, v2

    invoke-virtual {v4, v6, v12}, Landroid/util/SparseIntArray;->put(II)V

    .line 1102
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_PIXEL_Y_DIMENSION:I

    invoke-virtual {v4, v6, v12}, Landroid/util/SparseIntArray;->put(II)V

    .line 1103
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MAKER_NOTE:I

    or-int/lit8 v5, v9, 0x0

    invoke-virtual {v4, v6, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1104
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_USER_COMMENT:I

    invoke-virtual {v4, v6, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1105
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_RELATED_SOUND_FILE:I

    const/high16 v16, 0x20000

    or-int v17, v3, v16

    or-int/lit8 v7, v17, 0xd

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1106
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME_ORIGINAL:I

    or-int/lit8 v7, v17, 0x14

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1107
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME_DIGITIZED:I

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1108
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUB_SEC_TIME:I

    or-int/lit8 v7, v17, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1109
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUB_SEC_TIME_ORIGINAL:I

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1110
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUB_SEC_TIME_DIGITIZED:I

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1111
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_IMAGE_UNIQUE_ID:I

    or-int/lit8 v15, v17, 0x21

    invoke-virtual {v4, v6, v15}, Landroid/util/SparseIntArray;->put(II)V

    .line 1112
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_TIME:I

    invoke-virtual {v4, v6, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1113
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_F_NUMBER:I

    invoke-virtual {v4, v6, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1114
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_PROGRAM:I

    invoke-virtual {v4, v6, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1115
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SPECTRAL_SENSITIVITY:I

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1116
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_ISO_SPEED_RATINGS:I

    or-int/lit8 v7, v13, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1117
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_OECF:I

    invoke-virtual {v4, v6, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1118
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SHUTTER_SPEED_VALUE:I

    const/high16 v15, 0xa0000

    or-int/2addr v3, v15

    or-int/2addr v3, v2

    invoke-virtual {v4, v6, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 1119
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_APERTURE_VALUE:I

    invoke-virtual {v4, v6, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1120
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_BRIGHTNESS_VALUE:I

    invoke-virtual {v4, v6, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 1121
    iget-object v4, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v6, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_BIAS_VALUE:I

    invoke-virtual {v4, v6, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 1122
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_MAX_APERTURE_VALUE:I

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1123
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_DISTANCE:I

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1124
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_METERING_MODE:I

    invoke-virtual {v3, v4, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1125
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_LIGHT_SOURCE:I

    invoke-virtual {v3, v4, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1126
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FLASH:I

    invoke-virtual {v3, v4, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1127
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_LENGTH:I

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1128
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_AREA:I

    invoke-virtual {v3, v4, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 1129
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FLASH_ENERGY:I

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1130
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SPATIAL_FREQUENCY_RESPONSE:I

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1131
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_PLANE_X_RESOLUTION:I

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1132
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_PLANE_Y_RESOLUTION:I

    invoke-virtual {v3, v4, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1133
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_PLANE_RESOLUTION_UNIT:I

    invoke-virtual {v3, v4, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1134
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_LOCATION:I

    or-int/2addr v1, v13

    invoke-virtual {v3, v4, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 1135
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_INDEX:I

    invoke-virtual {v1, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1136
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SENSING_METHOD:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1137
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FILE_SOURCE:I

    or-int/lit8 v4, v9, 0x1

    invoke-virtual {v1, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 1138
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SCENE_TYPE:I

    invoke-virtual {v1, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 1139
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_CFA_PATTERN:I

    invoke-virtual {v1, v3, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1140
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_CUSTOM_RENDERED:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1141
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_EXPOSURE_MODE:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1142
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_WHITE_BALANCE:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1143
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DIGITAL_ZOOM_RATIO:I

    invoke-virtual {v1, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1144
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_FOCAL_LENGTH_IN_35_MM_FILE:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1145
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SCENE_CAPTURE_TYPE:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1146
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GAIN_CONTROL:I

    invoke-virtual {v1, v3, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 1147
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_CONTRAST:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1148
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SATURATION:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1149
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SHARPNESS:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1150
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DEVICE_SETTING_DESCRIPTION:I

    invoke-virtual {v1, v3, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1151
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_SUBJECT_DISTANCE_RANGE:I

    invoke-virtual {v1, v3, v14}, Landroid/util/SparseIntArray;->put(II)V

    .line 1152
    iget-object v1, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_IFD:I

    invoke-virtual {v1, v3, v12}, Landroid/util/SparseIntArray;->put(II)V

    new-array v1, v2, [I

    const/4 v3, 0x4

    aput v3, v1, v8

    .line 1155
    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->getFlagsFromAllowedIfds([I)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    .line 1156
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_VERSION_ID:I

    const/high16 v5, 0x10000

    or-int/2addr v5, v1

    or-int/lit8 v6, v5, 0x4

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1157
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE_REF:I

    const/high16 v6, 0x20000

    or-int v7, v1, v6

    or-int/lit8 v6, v7, 0x2

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1158
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE_REF:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1159
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE:I

    or-int v9, v1, v15

    or-int/2addr v9, v11

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1160
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1161
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_ALTITUDE_REF:I

    or-int/2addr v5, v2

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1162
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_ALTITUDE:I

    const/high16 v5, 0x50000

    or-int/2addr v5, v1

    or-int/lit8 v9, v5, 0x1

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1163
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_TIME_STAMP:I

    or-int/2addr v5, v11

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1164
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_SATTELLITES:I

    or-int/lit8 v5, v7, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1165
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_STATUS:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1166
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_MEASURE_MODE:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1167
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DOP:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1168
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_SPEED_REF:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1169
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_SPEED:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1170
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_TRACK_REF:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1171
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_TRACK:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1172
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IMG_DIRECTION_REF:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1173
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_IMG_DIRECTION:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1174
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_MAP_DATUM:I

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1175
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_LATITUDE_REF:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1176
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_LATITUDE:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1177
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_BEARING_REF:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1178
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_BEARING:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1179
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_DISTANCE_REF:I

    invoke-virtual {v3, v4, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 1180
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DEST_DISTANCE:I

    invoke-virtual {v3, v4, v9}, Landroid/util/SparseIntArray;->put(II)V

    .line 1181
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_PROCESSING_METHOD:I

    const/high16 v5, 0x70000

    or-int/2addr v5, v1

    or-int/2addr v5, v8

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1182
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_AREA_INFORMATION:I

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1183
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DATE_STAMP:I

    or-int/lit8 v5, v7, 0xb

    invoke-virtual {v3, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1184
    iget-object v3, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DIFFERENTIAL:I

    const/high16 v5, 0x30000

    or-int/2addr v1, v5

    or-int/lit8 v1, v1, 0xb

    invoke-virtual {v3, v4, v1}, Landroid/util/SparseIntArray;->put(II)V

    new-array v1, v2, [I

    aput v11, v1, v8

    .line 1187
    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->getFlagsFromAllowedIfds([I)I

    move-result v1

    shl-int/lit8 v1, v1, 0x18

    .line 1188
    iget-object v0, v0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_INTEROPERABILITY_INDEX:I

    const/high16 v3, 0x20000

    or-int/2addr v1, v3

    or-int/2addr v1, v8

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
    .end array-data
.end method

.method protected static isIfdAllowed(II)Z
    .locals 5

    .line 1021
    invoke-static {}, Lcom/arcsoft/camera/exif/IfdData;->getIfds()[I

    move-result-object v0

    .line 1022
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getAllowedIfdFlagsFromInfo(I)I

    move-result p0

    const/4 v1, 0x0

    move v2, v1

    .line 1023
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 1024
    aget v3, v0, v2

    if-ne p1, v3, :cond_0

    shr-int v3, p0, v2

    const/4 v4, 0x1

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_0

    return v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method protected static isOffsetTag(S)Z
    .locals 1

    .line 734
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sOffSetExifTags:Ljava/util/Set;

    invoke-static {p0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static toExifLatLong(D)[Lcom/arcsoft/camera/exif/Rational;
    .locals 7

    .line 987
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    double-to-int v0, p0

    int-to-double v1, v0

    sub-double/2addr p0, v1

    const-wide/high16 v1, 0x404e000000000000L    # 60.0

    mul-double/2addr p0, v1

    double-to-int v1, p0

    int-to-double v2, v1

    sub-double/2addr p0, v2

    const-wide v2, 0x40b7700000000000L    # 6000.0

    mul-double/2addr p0, v2

    double-to-int p0, p0

    const/4 p1, 0x3

    new-array p1, p1, [Lcom/arcsoft/camera/exif/Rational;

    .line 993
    new-instance v2, Lcom/arcsoft/camera/exif/Rational;

    int-to-long v3, v0

    const-wide/16 v5, 0x1

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    const/4 v0, 0x0

    aput-object v2, p1, v0

    new-instance v0, Lcom/arcsoft/camera/exif/Rational;

    int-to-long v1, v1

    invoke-direct {v0, v1, v2, v5, v6}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    const/4 v1, 0x1

    aput-object v0, p1, v1

    new-instance v0, Lcom/arcsoft/camera/exif/Rational;

    int-to-long v1, p0

    const-wide/16 v3, 0x64

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    const/4 p0, 0x2

    aput-object v0, p1, p0

    return-object p1
.end method


# virtual methods
.method public addDateTimeStampTag(IJLjava/util/TimeZone;)Z
    .locals 1

    .line 443
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME:I

    if-eq p1, v0, :cond_0

    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME_ORIGINAL:I

    if-eq p1, v0, :cond_0

    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_DATE_TIME_DIGITIZED:I

    if-ne p1, v0, :cond_1

    .line 444
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mDateTimeStampFormat:Ljava/text/DateFormat;

    invoke-virtual {v0, p4}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 445
    iget-object p4, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mDateTimeStampFormat:Ljava/text/DateFormat;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 447
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public addGpsDateTimeStampTag(J)Z
    .locals 9

    .line 964
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_DATE_STAMP:I

    iget-object v1, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mGPSDateStampFormat:Ljava/text/DateFormat;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 966
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 967
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mGPSTimeStampCalendar:Ljava/util/Calendar;

    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 968
    sget p1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_TIME_STAMP:I

    const/4 p2, 0x3

    new-array p2, p2, [Lcom/arcsoft/camera/exif/Rational;

    new-instance v0, Lcom/arcsoft/camera/exif/Rational;

    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mGPSTimeStampCalendar:Ljava/util/Calendar;

    const/16 v4, 0xb

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x1

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    aput-object v0, p2, v2

    new-instance v0, Lcom/arcsoft/camera/exif/Rational;

    iget-object v3, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mGPSTimeStampCalendar:Ljava/util/Calendar;

    const/16 v4, 0xc

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    int-to-long v3, v3

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    aput-object v0, p2, v1

    const/4 v0, 0x2

    new-instance v3, Lcom/arcsoft/camera/exif/Rational;

    iget-object v4, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mGPSTimeStampCalendar:Ljava/util/Calendar;

    const/16 v7, 0xd

    invoke-virtual {v4, v7}, Ljava/util/Calendar;->get(I)I

    move-result v4

    int-to-long v7, v4

    invoke-direct {v3, v7, v8, v5, v6}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    aput-object v3, p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 970
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1
.end method

.method public addGpsTags(DD)Z
    .locals 5

    .line 940
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE:I

    invoke-static {p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->toExifLatLong(D)[Lcom/arcsoft/camera/exif/Rational;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v0

    .line 941
    sget v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE_REF:I

    const-wide/16 v2, 0x0

    cmpl-double v4, p3, v2

    if-ltz v4, :cond_0

    const-string v4, "E"

    goto :goto_0

    :cond_0
    const-string v4, "W"

    :goto_0
    invoke-virtual {p0, v1, v4}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object v1

    .line 942
    sget v4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE:I

    invoke-static {p3, p4}, Lcom/arcsoft/camera/exif/ExifInterface;->toExifLatLong(D)[Lcom/arcsoft/camera/exif/Rational;

    move-result-object p3

    invoke-virtual {p0, v4, p3}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p3

    .line 943
    sget p4, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE_REF:I

    cmpl-double p1, p1, v2

    if-ltz p1, :cond_1

    const-string p1, "N"

    goto :goto_1

    :cond_1
    const-string p1, "S"

    :goto_1
    invoke-virtual {p0, p4, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz v0, :cond_2

    if-eqz p3, :cond_2

    if-eqz p1, :cond_2

    if-eqz v1, :cond_2

    .line 946
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 947
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 948
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    .line 949
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    const/4 p2, 0x1

    :cond_2
    return p2
.end method

.method public buildTag(IILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 7

    .line 738
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    const/4 v0, 0x0

    if-eqz p3, :cond_3

    if-eqz p0, :cond_3

    .line 740
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTypeFromInfo(I)S

    move-result v3

    .line 741
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getComponentCountFromInfo(I)I

    move-result v4

    if-eqz v4, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move v6, v1

    .line 743
    invoke-static {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->isIfdAllowed(II)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    .line 746
    :cond_1
    new-instance p0, Lcom/arcsoft/camera/exif/ExifTag;

    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v2

    move-object v1, p0

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/arcsoft/camera/exif/ExifTag;-><init>(SSIIZ)V

    .line 747
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return-object v0

    :cond_2
    return-object p0

    :cond_3
    return-object v0
.end method

.method public buildTag(ILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 1

    .line 700
    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getIfd(I)I

    move-result v0

    .line 701
    invoke-virtual {p0, p1, v0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->buildTag(IILjava/lang/Object;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    return-object p0
.end method

.method protected buildUninitializedTag(I)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 6

    .line 756
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    if-eqz p0, :cond_1

    .line 758
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTypeFromInfo(I)S

    move-result v2

    .line 759
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getComponentCountFromInfo(I)I

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move v5, p0

    .line 761
    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getIfd(I)I

    move-result v4

    .line 762
    new-instance p0, Lcom/arcsoft/camera/exif/ExifTag;

    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result v1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/arcsoft/camera/exif/ExifTag;-><init>(SSIIZ)V

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public clearExif()V
    .locals 2

    .line 455
    new-instance v0, Lcom/arcsoft/camera/exif/ExifData;

    sget-object v1, Lcom/arcsoft/camera/exif/ExifInterface;->DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/exif/ExifData;-><init>(Ljava/nio/ByteOrder;)V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    return-void
.end method

.method public deleteTag(I)V
    .locals 1

    .line 778
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 779
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->deleteTag(II)V

    return-void
.end method

.method public deleteTag(II)V
    .locals 0

    .line 561
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifData;->removeTag(SI)V

    return-void
.end method

.method public forceRewriteExif(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 553
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getAllTags()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->forceRewriteExif(Ljava/lang/String;Ljava/util/Collection;)V

    return-void
.end method

.method public forceRewriteExif(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 649
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->rewriteExif(Ljava/lang/String;Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 651
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    .line 652
    new-instance v1, Lcom/arcsoft/camera/exif/ExifData;

    sget-object v2, Lcom/arcsoft/camera/exif/ExifInterface;->DEFAULT_BYTE_ORDER:Ljava/nio/ByteOrder;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/exif/ExifData;-><init>(Ljava/nio/ByteOrder;)V

    iput-object v1, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v1, 0x0

    .line 656
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 657
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 658
    invoke-direct {p0, v2, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->doExifStreamIO(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 659
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 660
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->readExif([B)V

    .line 661
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->setTags(Ljava/util/Collection;)V

    .line 662
    invoke-virtual {p0, v1, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->writeExif([BLjava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 668
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 671
    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 664
    :goto_0
    :try_start_2
    invoke-static {v1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 665
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_1
    if-eqz v1, :cond_0

    .line 668
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 671
    :cond_0
    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    .line 672
    throw p1

    :cond_1
    :goto_2
    return-void
.end method

.method public getActualTagCount(II)I
    .locals 0

    .line 710
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 711
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result p0

    :goto_0
    return p0
.end method

.method public getAllTags()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 557
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getAllTags()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getDefinedTagCount(I)I
    .locals 0

    .line 705
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    if-eqz p0, :cond_0

    .line 706
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getComponentCountFromInfo(I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getDefinedTagDefaultIfd(I)I
    .locals 0

    .line 695
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    .line 696
    :cond_0
    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getIfd(I)I

    move-result p0

    :goto_0
    return p0
.end method

.method public getDefinedTagType(I)S
    .locals 0

    .line 715
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    .line 716
    :cond_0
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTypeFromInfo(I)S

    move-result p0

    :goto_0
    return p0
.end method

.method public getExifWriterStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .locals 1

    if-eqz p1, :cond_0

    .line 998
    new-instance v0, Lcom/arcsoft/camera/exif/ExifOutputStream;

    invoke-direct {v0, p1, p0}, Lcom/arcsoft/camera/exif/ExifOutputStream;-><init>(Ljava/io/OutputStream;Lcom/arcsoft/camera/exif/ExifInterface;)V

    .line 999
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/exif/ExifOutputStream;->setExifData(Lcom/arcsoft/camera/exif/ExifData;)V

    return-object v0

    .line 1002
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getExifWriterStream(Ljava/lang/String;)Ljava/io/OutputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 524
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 529
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifWriterStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    .line 526
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 527
    throw p0

    .line 531
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getLatLongAsDoubles()[D
    .locals 7

    .line 874
    sget v0, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagRationalValues(I)[Lcom/arcsoft/camera/exif/Rational;

    move-result-object v0

    .line 875
    sget v1, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LONGITUDE_REF:I

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagStringValue(I)Ljava/lang/String;

    move-result-object v1

    .line 876
    sget v2, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE:I

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagRationalValues(I)[Lcom/arcsoft/camera/exif/Rational;

    move-result-object v2

    .line 877
    sget v3, Lcom/arcsoft/camera/exif/ExifInterface;->EXIF_TAG_GPS_LATITUDE_REF:I

    invoke-virtual {p0, v3}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagStringValue(I)Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    if-eqz p0, :cond_1

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    if-eqz v0, :cond_1

    .line 879
    array-length v4, v2

    const/4 v5, 0x3

    if-lt v4, v5, :cond_0

    array-length v4, v0

    if-lt v4, v5, :cond_0

    const/4 v4, 0x2

    new-array v4, v4, [D

    .line 881
    invoke-static {v2, p0}, Lcom/arcsoft/camera/exif/ExifInterface;->convertLatOrLongToDouble([Lcom/arcsoft/camera/exif/Rational;Ljava/lang/String;)D

    move-result-wide v5

    aput-wide v5, v4, v3

    const/4 p0, 0x1

    .line 882
    invoke-static {v0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->convertLatOrLongToDouble([Lcom/arcsoft/camera/exif/Rational;Ljava/lang/String;)D

    move-result-wide v0

    aput-wide v0, v4, p0

    return-object v4

    :cond_0
    new-array p0, v3, [D

    return-object p0

    :cond_1
    new-array p0, v3, [D

    return-object p0
.end method

.method public getTag(I)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 1

    .line 351
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 352
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    return-object p0
.end method

.method public getTag(II)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 1

    .line 681
    invoke-static {p2}, Lcom/arcsoft/camera/exif/ExifTag;->isValidIfd(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 682
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifTagKey(I)S

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifData;->getTag(SI)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getTagByteValue(I)Ljava/lang/Byte;
    .locals 1

    .line 1298
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1299
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagByteValue(II)Ljava/lang/Byte;

    move-result-object p0

    return-object p0
.end method

.method public getTagByteValue(II)Ljava/lang/Byte;
    .locals 0

    .line 1267
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagByteValues(II)[B

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1268
    array-length p1, p0

    if-gtz p1, :cond_0

    goto :goto_0

    .line 1271
    :cond_0
    new-instance p1, Ljava/lang/Byte;

    const/4 p2, 0x0

    aget-byte p0, p0, p2

    invoke-direct {p1, p0}, Ljava/lang/Byte;-><init>(B)V

    return-object p1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTagByteValues(I)[B
    .locals 1

    .line 1283
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1284
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagByteValues(II)[B

    move-result-object p0

    return-object p0
.end method

.method public getTagByteValues(II)[B
    .locals 0

    .line 1275
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0

    .line 1279
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueBytes()[B

    move-result-object p0

    return-object p0
.end method

.method protected getTagDefinition(SI)I
    .locals 0

    .line 641
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-static {p2, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    return p0
.end method

.method protected getTagDefinitionsForTagId(S)[I
    .locals 8

    .line 795
    invoke-static {}, Lcom/arcsoft/camera/exif/IfdData;->getIfds()[I

    move-result-object v0

    .line 796
    array-length v1, v0

    .line 797
    new-array v1, v1, [I

    .line 799
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 801
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_1

    aget v6, v0, v4

    .line 802
    invoke-static {v6, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v6

    .line 803
    invoke-virtual {p0, v6}, Landroid/util/SparseIntArray;->get(I)I

    move-result v7

    if-eqz v7, :cond_0

    add-int/lit8 v7, v5, 0x1

    .line 804
    aput v6, v1, v5

    move v5, v7

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    if-nez v5, :cond_2

    const/4 p0, 0x0

    goto :goto_1

    .line 807
    :cond_2
    invoke-static {v1, v3, v5}, Ljava/util/Arrays;->copyOfRange([III)[I

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method protected getTagInfo()Landroid/util/SparseIntArray;
    .locals 1

    .line 978
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    if-nez v0, :cond_0

    .line 979
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    .line 980
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->initTagInfo()V

    .line 982
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method public getTagIntValue(I)Ljava/lang/Integer;
    .locals 1

    .line 1262
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1263
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagIntValue(II)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getTagIntValue(II)Ljava/lang/Integer;
    .locals 0

    .line 1254
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagIntValues(II)[I

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 1255
    array-length p2, p0

    if-gtz p2, :cond_0

    goto :goto_0

    .line 1258
    :cond_0
    new-instance p2, Ljava/lang/Integer;

    aget p0, p0, p1

    invoke-direct {p2, p0}, Ljava/lang/Integer;-><init>(I)V

    return-object p2

    .line 1256
    :cond_1
    :goto_0
    new-instance p0, Ljava/lang/Integer;

    invoke-direct {p0, p1}, Ljava/lang/Integer;-><init>(I)V

    return-object p0
.end method

.method public getTagIntValues(I)[I
    .locals 1

    .line 1317
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1318
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagIntValues(II)[I

    move-result-object p0

    return-object p0
.end method

.method public getTagIntValues(II)[I
    .locals 0

    .line 1332
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1333
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueInts()[I

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getTagLongValue(I)Ljava/lang/Long;
    .locals 1

    .line 1239
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1240
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagLongValue(II)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public getTagLongValue(II)Ljava/lang/Long;
    .locals 2

    .line 1231
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagLongValues(II)[J

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1232
    array-length p1, p0

    if-gtz p1, :cond_0

    goto :goto_0

    .line 1235
    :cond_0
    new-instance p1, Ljava/lang/Long;

    const/4 p2, 0x0

    aget-wide v0, p0, p2

    invoke-direct {p1, v0, v1}, Ljava/lang/Long;-><init>(J)V

    return-object p1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTagLongValues(I)[J
    .locals 1

    .line 1327
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1328
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagLongValues(II)[J

    move-result-object p0

    return-object p0
.end method

.method public getTagLongValues(II)[J
    .locals 0

    .line 1312
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1313
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueLongs()[J

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getTagRationalValue(I)Lcom/arcsoft/camera/exif/Rational;
    .locals 1

    .line 1322
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1323
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagRationalValue(II)Lcom/arcsoft/camera/exif/Rational;

    move-result-object p0

    return-object p0
.end method

.method public getTagRationalValue(II)Lcom/arcsoft/camera/exif/Rational;
    .locals 0

    .line 1303
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagRationalValues(II)[Lcom/arcsoft/camera/exif/Rational;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1305
    array-length p1, p0

    if-eqz p1, :cond_0

    .line 1306
    new-instance p1, Lcom/arcsoft/camera/exif/Rational;

    const/4 p2, 0x0

    aget-object p0, p0, p2

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/exif/Rational;-><init>(Lcom/arcsoft/camera/exif/Rational;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getTagRationalValues(I)[Lcom/arcsoft/camera/exif/Rational;
    .locals 1

    .line 1293
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1294
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagRationalValues(II)[Lcom/arcsoft/camera/exif/Rational;

    move-result-object p0

    return-object p0
.end method

.method public getTagRationalValues(II)[Lcom/arcsoft/camera/exif/Rational;
    .locals 0

    .line 1288
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1289
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueRationals()[Lcom/arcsoft/camera/exif/Rational;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getTagStringValue(I)Ljava/lang/String;
    .locals 1

    .line 1226
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1227
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagStringValue(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTagStringValue(II)Ljava/lang/String;
    .locals 0

    .line 1218
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1222
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTagValue(I)Ljava/lang/Object;
    .locals 1

    .line 1249
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 1250
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagValue(II)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getTagValue(II)Ljava/lang/Object;
    .locals 0

    .line 1244
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 1245
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValue()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getTagsForIfdId(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 615
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifData;->getAllTagsForIfd(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getTagsForTagId(S)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S)",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;"
        }
    .end annotation

    .line 677
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifData;->getAllTagsForTagId(S)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getThumbBytes()[B
    .locals 1

    .line 823
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 825
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    return-object p0

    .line 827
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->hasUncompressedStrip()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    new-array p0, v0, [B

    return-object p0

    :cond_1
    new-array p0, v0, [B

    return-object p0
.end method

.method public getThumbnail()[B
    .locals 0

    .line 774
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    return-object p0
.end method

.method public getThumbnailBitmap()Landroid/graphics/Bitmap;
    .locals 2

    .line 720
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 722
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getCompressedThumbnail()[B

    move-result-object p0

    const/4 v0, 0x0

    .line 723
    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 725
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->hasUncompressedStrip()Z

    const/4 p0, 0x0

    return-object p0
.end method

.method public getUserComment()Ljava/lang/String;
    .locals 0

    .line 836
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->getUserComment()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasThumb()Z
    .locals 0

    .line 901
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    if-eqz p0, :cond_0

    .line 902
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isTagCountDefined(I)Z
    .locals 0

    .line 686
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    .line 687
    :cond_0
    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getComponentCountFromInfo(I)I

    move-result p0

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    :cond_1
    :goto_0
    return p1
.end method

.method public isThumbCompressed()Z
    .locals 0

    .line 956
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    if-eqz p0, :cond_0

    .line 957
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifData;->hasCompressedThumbnail()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public readExif(Ljava/io/InputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 428
    :try_start_0
    new-instance v0, Lcom/arcsoft/camera/exif/ExifReader;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/exif/ExifReader;-><init>(Lcom/arcsoft/camera/exif/ExifInterface;)V

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/exif/ExifReader;->read(Ljava/io/InputStream;)Lcom/arcsoft/camera/exif/ExifData;

    move-result-object v0
    :try_end_0
    .catch Lcom/arcsoft/camera/exif/ExifInvalidFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 432
    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    .line 433
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-void

    :catch_0
    move-exception p0

    .line 430
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "invalid exif format : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 435
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public readExif(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 491
    :try_start_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 492
    :try_start_1
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifInterface;->readExif(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 497
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-void

    :catch_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catch_1
    move-exception p0

    .line 494
    :goto_0
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 495
    throw p0

    .line 499
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public readExif([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 386
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->readExif(Ljava/io/InputStream;)V

    return-void
.end method

.method public removeCompressedThumb()V
    .locals 1

    .line 691
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifData;->setCompressedThumbnail([B)V

    return-void
.end method

.method public removeTagDefinition(I)V
    .locals 0

    .line 936
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    return-void
.end method

.method public resetTagDefinitions()V
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 319
    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mExifTagInfo:Landroid/util/SparseIntArray;

    :cond_0
    return-void
.end method

.method public rewriteExif(Ljava/lang/String;Ljava/util/Collection;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 570
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 571
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Lcom/arcsoft/camera/exif/ExifInvalidFormatException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 572
    :try_start_1
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Lcom/arcsoft/camera/exif/ExifInvalidFormatException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 573
    :try_start_2
    invoke-static {v2, p0}, Lcom/arcsoft/camera/exif/ExifParser;->parse(Ljava/io/InputStream;Lcom/arcsoft/camera/exif/ExifInterface;)Lcom/arcsoft/camera/exif/ExifParser;

    move-result-object v3

    .line 574
    invoke-virtual {v3}, Lcom/arcsoft/camera/exif/ExifParser;->getOffsetToExifEndFromSOF()I

    move-result v3

    int-to-long v8, v3

    .line 576
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v4, "rw"

    invoke-direct {v3, v1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Lcom/arcsoft/camera/exif/ExifInvalidFormatException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 577
    :try_start_3
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    cmp-long v0, v0, v8

    if-ltz v0, :cond_0

    .line 581
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v4

    sget-object v5, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    const-wide/16 v6, 0x0

    invoke-virtual/range {v4 .. v9}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0

    .line 582
    invoke-virtual {p0, v0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->rewriteExif(Ljava/nio/ByteBuffer;Ljava/util/Collection;)Z

    move-result p0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lcom/arcsoft/camera/exif/ExifInvalidFormatException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 588
    invoke-static {v2}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 589
    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 590
    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    goto :goto_6

    .line 578
    :cond_0
    :try_start_4
    new-instance p0, Ljava/io/IOException;

    const-string p2, "Filesize changed during operation"

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lcom/arcsoft/camera/exif/ExifInvalidFormatException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v3, v0

    :goto_0
    move-object v0, v2

    goto :goto_7

    :catch_2
    move-exception p0

    move-object v3, v0

    :goto_1
    move-object v0, v2

    goto :goto_3

    :catch_3
    move-exception p0

    move-object v3, v0

    :goto_2
    move-object v0, v2

    goto :goto_4

    :catchall_2
    move-exception p0

    move-object v3, v0

    goto :goto_7

    :catch_4
    move-exception p0

    move-object v3, v0

    goto :goto_3

    :catch_5
    move-exception p0

    move-object v3, v0

    goto :goto_4

    :catchall_3
    move-exception p0

    move-object p1, v0

    move-object v3, p1

    goto :goto_7

    :catch_6
    move-exception p0

    move-object p1, v0

    move-object v3, p1

    .line 586
    :goto_3
    :try_start_5
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInvalidFormatException;->printStackTrace()V

    goto :goto_5

    :catch_7
    move-exception p0

    move-object p1, v0

    move-object v3, p1

    .line 584
    :goto_4
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 588
    :goto_5
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 589
    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 590
    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    const/4 p0, 0x0

    :goto_6
    return p0

    :catchall_4
    move-exception p0

    .line 588
    :goto_7
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 589
    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 590
    invoke-static {p1}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 591
    throw p0
.end method

.method public rewriteExif(Ljava/nio/ByteBuffer;Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "Ljava/util/Collection<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 340
    :try_start_0
    new-instance v0, Lcom/arcsoft/camera/exif/ExifModifier;

    invoke-direct {v0, p1, p0}, Lcom/arcsoft/camera/exif/ExifModifier;-><init>(Ljava/nio/ByteBuffer;Lcom/arcsoft/camera/exif/ExifInterface;)V

    .line 341
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/exif/ExifTag;

    .line 342
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/exif/ExifModifier;->modifyTag(Lcom/arcsoft/camera/exif/ExifTag;)V

    goto :goto_0

    .line 344
    :cond_0
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifModifier;->commit()Z

    move-result p0
    :try_end_0
    .catch Lcom/arcsoft/camera/exif/ExifInvalidFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 346
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "invalid exif format : "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCompressedThumb(Landroid/graphics/Bitmap;)Z
    .locals 3

    .line 783
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 784
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x5a

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 785
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->setCompressedThumb([B)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setCompressedThumb([B)Z
    .locals 1

    .line 893
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    if-eqz v0, :cond_0

    .line 894
    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/ExifData;->clearThumbAndStrips()V

    .line 895
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifData;->setCompressedThumbnail([B)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public setExif(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;)V"
        }
    .end annotation

    .line 409
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->clearExif()V

    .line 410
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->setTags(Ljava/util/Collection;)V

    return-void
.end method

.method public setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;
    .locals 0

    .line 645
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifInterface;->mData:Lcom/arcsoft/camera/exif/ExifData;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifData;->addTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    return-object p0
.end method

.method public setTagDefinition(SISS[I)I
    .locals 8

    .line 211
    sget-object v0, Lcom/arcsoft/camera/exif/ExifInterface;->sBannedDefines:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 215
    :cond_0
    invoke-static {p2}, Lcom/arcsoft/camera/exif/ExifTag;->isValidIfd(I)Z

    move-result v0

    .line 216
    invoke-static {p3}, Lcom/arcsoft/camera/exif/ExifTag;->isValidType(S)Z

    move-result v2

    if-eqz v0, :cond_9

    if-nez v2, :cond_1

    goto :goto_2

    .line 220
    :cond_1
    invoke-static {p2, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->TagConstant(IS)I

    move-result v0

    if-ne v0, v1, :cond_2

    return v1

    .line 224
    :cond_2
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagDefinitionsForTagId(S)[I

    move-result-object p1

    .line 225
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object v2

    .line 228
    array-length v3, p5

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v5, v3, :cond_5

    aget v7, p5, v5

    if-eq p2, v7, :cond_3

    const/4 v6, 0x1

    .line 231
    :cond_3
    invoke-static {v7}, Lcom/arcsoft/camera/exif/ExifTag;->isValidIfd(I)Z

    move-result v7

    if-nez v7, :cond_4

    return v1

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    if-nez v6, :cond_6

    return v1

    .line 237
    :cond_6
    invoke-static {p5}, Lcom/arcsoft/camera/exif/ExifInterface;->getFlagsFromAllowedIfds([I)I

    move-result p2

    if-eqz p1, :cond_8

    .line 240
    array-length p5, p1

    :goto_1
    if-ge v4, p5, :cond_8

    aget v3, p1, v4

    .line 241
    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v3

    .line 242
    invoke-static {v3}, Lcom/arcsoft/camera/exif/ExifInterface;->getAllowedIfdFlagsFromInfo(I)I

    move-result v3

    and-int/2addr v3, p2

    if-eqz v3, :cond_7

    return v1

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 248
    :cond_8
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifInterface;->getTagInfo()Landroid/util/SparseIntArray;

    move-result-object p0

    shl-int/lit8 p1, p2, 0x18

    or-int/2addr p1, p4

    shl-int/lit8 p2, p3, 0x10

    or-int/2addr p1, p2

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseIntArray;->put(II)V

    return v0

    :cond_9
    :goto_2
    return v1
.end method

.method public setTagValue(IILjava/lang/Object;)Z
    .locals 0

    .line 769
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getTag(II)Lcom/arcsoft/camera/exif/ExifTag;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 770
    invoke-virtual {p0, p3}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setTagValue(ILjava/lang/Object;)Z
    .locals 1

    .line 636
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifInterface;->getDefinedTagDefaultIfd(I)I

    move-result v0

    .line 637
    invoke-virtual {p0, p1, v0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->setTagValue(IILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public setTags(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/arcsoft/camera/exif/ExifTag;",
            ">;)V"
        }
    .end annotation

    .line 789
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/exif/ExifTag;

    .line 790
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->setTag(Lcom/arcsoft/camera/exif/ExifTag;)Lcom/arcsoft/camera/exif/ExifTag;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeExif(Landroid/graphics/Bitmap;Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 391
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifWriterStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p0

    .line 392
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x5a

    invoke-virtual {p1, p2, v0, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 393
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    return-void

    .line 395
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeExif(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    .line 622
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifWriterStream(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0

    .line 623
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 p2, 0x5a

    invoke-virtual {p1, p0, p2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 624
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 629
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catch_0
    move-exception p0

    .line 626
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 627
    throw p0

    .line 631
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeExif(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 479
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifWriterStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p2

    .line 480
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->doExifStreamIO(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 481
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    return-void

    .line 483
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeExif(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    .line 539
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifWriterStream(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0

    .line 540
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera/exif/ExifInterface;->doExifStreamIO(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 541
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 546
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catch_0
    move-exception p0

    .line 543
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 544
    throw p0

    .line 548
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeExif(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    .line 600
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 601
    :try_start_1
    invoke-virtual {p0, v1, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->writeExif(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 607
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-void

    :catch_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catch_1
    move-exception p0

    .line 603
    :goto_0
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 604
    throw p0

    .line 610
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeExif([BLjava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 460
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifWriterStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;

    move-result-object p0

    const/4 p2, 0x0

    .line 461
    array-length v0, p1

    invoke-virtual {p0, p1, p2, v0}, Ljava/io/OutputStream;->write([BII)V

    .line 462
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    return-void

    .line 464
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public writeExif([BLjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    .line 507
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/exif/ExifInterface;->getExifWriterStream(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0

    const/4 p0, 0x0

    .line 508
    array-length p2, p1

    invoke-virtual {v0, p1, p0, p2}, Ljava/io/OutputStream;->write([BII)V

    .line 509
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 514
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catch_0
    move-exception p0

    .line 511
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifInterface;->closeSilently(Ljava/io/Closeable;)V

    .line 512
    throw p0

    .line 516
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Argument is null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
