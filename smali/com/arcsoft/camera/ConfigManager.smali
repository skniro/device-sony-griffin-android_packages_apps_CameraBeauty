.class public Lcom/arcsoft/camera/ConfigManager;
.super Ljava/lang/Object;
.source "ConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;
    }
.end annotation


# static fields
.field private static final ANTISHAKING_INTENSITY_NAME:Ljava/lang/String; = "as.lIntensity"

.field public static final CAMERA_APP_START:Ljava/lang/String; = "arcsoft.camera.start"

.field public static final CAMERA_APP_STOP:Ljava/lang/String; = "arcsoft.camera.stop"

.field private static final COMMON_COMPARE_VIEW_NAME:Ljava/lang/String; = "com.bCompareView"

.field private static final COMMON_DEBUG_FEATURE:Ljava/lang/String; = "com.bDebugFeature"

.field private static final COMMON_DEBUG_MODE_NAME:Ljava/lang/String; = "com.bDebugMode"

.field private static final COMMON_DUMP_KPI_LOG:Ljava/lang/String; = "com.bDumpKpiLog"

.field private static final COMMON_LOAD_YUV_IMG:Ljava/lang/String; = "com.bNeedLoadYUVImg"

.field private static final COMMON_NEED_DUMP_YUV_NAME:Ljava/lang/String; = "com.bNeedDumpYUVImg"

.field private static final COMMON_SHOT_MODE_NAME:Ljava/lang/String; = "com.shotmode"

.field private static CONFIG_FILE_PATH:Ljava/lang/String; = null

.field public static final CONFIG_SELECT_DISABLE:I = 0x0

.field public static final CONFIG_SELECT_FEATURE_ALL:I = 0x1

.field public static final CONFIG_SELECT_FEATURE_ANTISHAKING:I = 0x8

.field public static final CONFIG_SELECT_FEATURE_BURST_PANAROMA:I = 0x4

.field public static final CONFIG_SELECT_FEATURE_DYNAMIICLIGHTING:I = 0x7

.field public static final CONFIG_SELECT_FEATURE_HDR:I = 0x3

.field public static final CONFIG_SELECT_FEATURE_NIGHTHAWK:I = 0x5

.field public static final CONFIG_SELECT_FEATURE_NIGHTSHOT:I = 0x2

.field public static final CONFIG_SELECT_FEATURE_SMARTDENOISE:I = 0x6

.field private static final DEBUG_TOOL_PACKAGE_NAME:Ljava/lang/String; = "com.arcsoft.camera.debugtool"

.field private static final DELIGHT_SCENE_INTENSITY_NAME:Ljava/lang/String; = "dl.lSceneIntensity"

.field private static final DELIGHT_SCENE_SATURATION_NAME:Ljava/lang/String; = "dl.lSceneSaturation"

.field private static final DENOISE_COLOR_LEVEL_NAME:Ljava/lang/String; = "dn.lColorLevel"

.field private static final DENOISE_LEVEL_NAME:Ljava/lang/String; = "dn.lDenoisLevel"

.field private static final DENOISE_LUMIN_LEVEL_NAME:Ljava/lang/String; = "dn.lLuminLevel"

.field private static final DENOISE_NCF_NAME:Ljava/lang/String; = "dn.bNCF"

.field private static final DENOISE_RING_NOISE_LEVEL_NAME:Ljava/lang/String; = "dn.lRingNoiseLevel"

.field private static final DENOISE_SHARP_LEVEL_NAME:Ljava/lang/String; = "dn.lSharpLevel"

.field private static final DENOISE_TYPE_NAME:Ljava/lang/String; = "dn.iDenoiserType"

.field public static final DISPLAY_SIZE_18X9:I = 0xa

.field public static final DISPLAY_SIZE_21X9:I = 0xb

.field private static final EXPOSURE_ALL:Ljava/lang/String; = "exposure.all"

.field private static final EXPOSURE_MAX:Ljava/lang/String; = "exposure.max"

.field private static final EXPOSURE_MIN:Ljava/lang/String; = "exposure.min"

.field private static final EXPOSURE_SELECT:Ljava/lang/String; = "exposure.select"

.field private static final FRONT_CAMERA_SUFFIX:Ljava/lang/String; = ".front"

.field private static final HDR_AUTO_EV_NAME:Ljava/lang/String; = "hdr.lAutoEV"

.field private static final HDR_BRIGHTNESS_NAME:Ljava/lang/String; = "hdr.lBrightness"

.field private static final HDR_HIGH_EV_NAME:Ljava/lang/String; = "hdr.lHighEV"

.field private static final HDR_LOW_EV_NAME:Ljava/lang/String; = "hdr.lLowEV"

.field private static final HDR_NORMAL_EV_NAME:Ljava/lang/String; = "hdr.lNormalEV"

.field private static final HDR_TONE_LENGTH_NAME:Ljava/lang/String; = "hdr.lToneLength"

.field private static final NIGHTHAWK_AUTO_CONTRAST_NAME:Ljava/lang/String; = "nh.bAutoContrast"

.field private static final NIGHTHAWK_CONTRAST_NAME:Ljava/lang/String; = "nh.lContrast"

.field private static final NIGHTHAWK_DENOISE_NAME:Ljava/lang/String; = "nh.lDenoise"

.field private static final NIGHTHAWK_INTENSITY_NAME:Ljava/lang/String; = "nh.lIntensity"

.field private static final NIGHTHAWK_NEED_DENOISE_NAME:Ljava/lang/String; = "nh.bNeedDenoise"

.field private static final NIGHTHAWK_SATURATION_NAME:Ljava/lang/String; = "nh.lSaturation"

.field private static final NIGHTSHOT_INTENSITY_NAME:Ljava/lang/String; = "ns.lIntensity"

.field private static final NIGHTSHOT_LIGHT_INTENSITY_NAME:Ljava/lang/String; = "ns.lLightIntensity"

.field private static final NIGHTSHOT_NEED_SHARPEN_NAME:Ljava/lang/String; = "ns.bNeedSharpen"

.field private static final NIGHTSHOT_SATURATION_NAME:Ljava/lang/String; = "ns.lSaturation"

.field private static final NIGHTSHOT_SCENE_CONTRAST_NAME:Ljava/lang/String; = "ns.lSceneContrast"

.field private static final NIGHTSHOT_SHARP_INTENSITY_NAME:Ljava/lang/String; = "ns.lSharpenIntensity"

.field private static final PMK_PREVIEW_MODE_NAME:Ljava/lang/String; = "pmk.bPreviewMode"

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static displaySizeType:I

.field private static mContext:Landroid/content/Context;

.field private static mExposureMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 27
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/cam.cfg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/ConfigManager;->CONFIG_FILE_PATH:Ljava/lang/String;

    .line 29
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ConfigManager"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ConfigManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    .line 106
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/arcsoft/camera/ConfigManager;->mExposureMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 107
    sput-object v0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    const/16 v0, 0xa

    .line 108
    sput v0, Lcom/arcsoft/camera/ConfigManager;->displaySizeType:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static displayTypeIs18x9()Z
    .locals 2

    .line 589
    sget v0, Lcom/arcsoft/camera/ConfigManager;->displaySizeType:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getAntiShakingIntensity(Z)I
    .locals 2

    .line 498
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "as.lIntensity"

    goto :goto_0

    :cond_0
    const-string p0, "as.lIntensity.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 500
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 503
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 501
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0021

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getCpuInfo()V
    .locals 11

    .line 560
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getNumCores()I

    move-result v0

    .line 561
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    :goto_0
    if-ge v4, v0, :cond_2

    const-string v5, "N/A"

    .line 564
    aput-object v5, v1, v4

    .line 566
    :try_start_0
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/FileReader;

    const-string v7, "/sys/devices/system/cpu/cpu%d/cpufreq/scaling_cur_freq"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v2

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 567
    :try_start_1
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v4
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 575
    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catch_0
    move-exception v3

    goto :goto_3

    :catch_1
    move-exception v3

    goto :goto_1

    :catch_2
    move-exception v3

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_5

    :catch_3
    move-exception v5

    move-object v10, v5

    move-object v5, v3

    move-object v3, v10

    .line 571
    :goto_1
    :try_start_3
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v5, :cond_0

    .line 575
    :try_start_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v3

    goto :goto_3

    :catch_5
    move-exception v5

    move-object v10, v5

    move-object v5, v3

    move-object v3, v10

    .line 569
    :goto_2
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v5, :cond_0

    .line 575
    :try_start_6
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6

    goto :goto_4

    :catch_6
    move-exception v3

    .line 577
    :goto_3
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_4
    move-object v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v3, v5

    :goto_5
    if-eqz v3, :cond_1

    .line 575
    :try_start_7
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_6

    :catch_7
    move-exception v1

    .line 577
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 580
    :cond_1
    :goto_6
    throw v0

    :cond_2
    return-void
.end method

.method public static getDebugFeature()I
    .locals 2

    .line 214
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v1, "com.bDebugFeature"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 216
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a003f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    return v0

    .line 218
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static getDelightSceneIntensity(Z)I
    .locals 2

    .line 286
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dl.lSceneIntensity"

    goto :goto_0

    :cond_0
    const-string p0, "dl.lSceneIntensity.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 288
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 291
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 289
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0024

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDelightSceneSaturation(Z)I
    .locals 2

    .line 295
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dl.lSceneSaturation"

    goto :goto_0

    :cond_0
    const-string p0, "dl.lSceneSaturation.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 297
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 300
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 298
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0025

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDenoiseColorLevel(Z)I
    .locals 2

    .line 231
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dn.lColorLevel"

    goto :goto_0

    :cond_0
    const-string p0, "dn.lColorLevel.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 233
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 236
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 234
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0026

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDenoiseLevel(Z)I
    .locals 2

    .line 222
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dn.lDenoisLevel"

    goto :goto_0

    :cond_0
    const-string p0, "dn.lDenoisLevel.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 224
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 227
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 225
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0027

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDenoiseLuminLevel(Z)I
    .locals 2

    .line 240
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dn.lLuminLevel"

    goto :goto_0

    :cond_0
    const-string p0, "dn.lLuminLevel.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 242
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 245
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 243
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0028

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDenoiseNCF(Z)I
    .locals 2

    .line 276
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dn.bNCF"

    goto :goto_0

    :cond_0
    const-string p0, "dn.bNCF.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 278
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 281
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 279
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a002c

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDenoiseRingNoiseLevel(Z)I
    .locals 2

    .line 258
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dn.lRingNoiseLevel"

    goto :goto_0

    :cond_0
    const-string p0, "dn.lRingNoiseLevel.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 260
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 263
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 261
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0029

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDenoiseSharpLevel(Z)I
    .locals 2

    .line 249
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dn.lSharpLevel"

    goto :goto_0

    :cond_0
    const-string p0, "dn.lSharpLevel.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 251
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 254
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 252
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a002a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getDenoiseType(Z)I
    .locals 2

    .line 267
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "dn.iDenoiserType"

    goto :goto_0

    :cond_0
    const-string p0, "dn.iDenoiserType.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 269
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 272
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 270
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a002b

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getExposureAll(Z)I
    .locals 2

    .line 358
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v0, "exposure.all"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_1

    .line 359
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 362
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 360
    :cond_1
    :goto_0
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0020

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getExposureMax(Z)I
    .locals 2

    .line 366
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v0, "exposure.max"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_1

    .line 367
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 370
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x2

    return p0
.end method

.method public static getExposureMin(Z)I
    .locals 2

    .line 374
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v0, "exposure.min"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_1

    .line 375
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 378
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, -0x2

    return p0
.end method

.method public static getExposureSelect()Ljava/lang/String;
    .locals 3

    .line 381
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mExposureMap:Ljava/util/Map;

    const-string v1, "exposure.select"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 382
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method public static getHDRAutoEV(Z)I
    .locals 2

    .line 349
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "hdr.lAutoEV"

    goto :goto_0

    :cond_0
    const-string p0, "hdr.lAutoEV.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 351
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 354
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 352
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a002d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getHDRBrightness(Z)I
    .locals 2

    .line 340
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "hdr.lBrightness"

    goto :goto_0

    :cond_0
    const-string p0, "hdr.lBrightness.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 342
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 345
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 343
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a002e

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getHDRHighEV(Z)I
    .locals 2

    .line 322
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "hdr.lHighEV"

    goto :goto_0

    :cond_0
    const-string p0, "hdr.lHighEV.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 324
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 327
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 325
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a002f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getHDRLowEV(Z)I
    .locals 2

    .line 304
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "hdr.lLowEV"

    goto :goto_0

    :cond_0
    const-string p0, "hdr.lLowEV.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 306
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 309
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 307
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0030

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getHDRNormalEV(Z)I
    .locals 2

    .line 313
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "hdr.lNormalEV"

    goto :goto_0

    :cond_0
    const-string p0, "hdr.lNormalEV.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 315
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 318
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 316
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0031

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getHDRToneLength(Z)I
    .locals 2

    .line 331
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "hdr.lToneLength"

    goto :goto_0

    :cond_0
    const-string p0, "hdr.lToneLength.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 333
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 336
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 334
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0032

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getLoadFileType()Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;
    .locals 2

    .line 182
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v1, "com.bNeedLoadYUVImg"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 184
    sget-object v0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NONE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    return-object v0

    .line 186
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->values()[Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object v0, v1, v0

    return-object v0
.end method

.method public static getNightHawkAutoContrast(Z)I
    .locals 2

    .line 480
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "nh.bAutoContrast"

    goto :goto_0

    :cond_0
    const-string p0, "nh.bAutoContrast.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 482
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 485
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 483
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0033

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightHawkContrast(Z)I
    .locals 2

    .line 453
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "nh.lContrast"

    goto :goto_0

    :cond_0
    const-string p0, "nh.lContrast.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 455
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 458
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 456
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0034

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightHawkDenoise(Z)I
    .locals 2

    .line 462
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "nh.lDenoise"

    goto :goto_0

    :cond_0
    const-string p0, "nh.lDenoise.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 464
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 467
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 465
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0035

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightHawkIntensity(Z)I
    .locals 2

    .line 444
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "nh.lIntensity"

    goto :goto_0

    :cond_0
    const-string p0, "nh.lIntensity.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 446
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 449
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 447
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0036

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightHawkNeedDenoise(Z)I
    .locals 2

    .line 489
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "nh.bNeedDenoise"

    goto :goto_0

    :cond_0
    const-string p0, "nh.bNeedDenoise.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 491
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 494
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 492
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0037

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightHawkSaturation(Z)I
    .locals 2

    .line 471
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "nh.lSaturation"

    goto :goto_0

    :cond_0
    const-string p0, "nh.lSaturation.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 473
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 476
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 474
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0038

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightShotIntensity(Z)I
    .locals 2

    .line 390
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "ns.lIntensity"

    goto :goto_0

    :cond_0
    const-string p0, "ns.lIntensity.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 392
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 395
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 393
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a003b

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightShotLightIntensity(Z)I
    .locals 2

    .line 399
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "ns.lLightIntensity"

    goto :goto_0

    :cond_0
    const-string p0, "ns.lLightIntensity.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 401
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 404
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 402
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a003a

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightShotNeedSharpenOrUVEnhance(Z)I
    .locals 2

    .line 426
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "ns.bNeedSharpen"

    goto :goto_0

    :cond_0
    const-string p0, "ns.bNeedSharpen.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 428
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 431
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 429
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a003e

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightShotSaturation(Z)I
    .locals 2

    .line 408
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "ns.lSaturation"

    goto :goto_0

    :cond_0
    const-string p0, "ns.lSaturation.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 410
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 413
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 411
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a003c

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightShotSceneContrast(Z)I
    .locals 2

    .line 417
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "ns.lSceneContrast"

    goto :goto_0

    :cond_0
    const-string p0, "ns.lSceneContrast.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 419
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 422
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 420
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a0039

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getNightShotSharpenIntensity(Z)I
    .locals 2

    .line 435
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "ns.lSharpenIntensity"

    goto :goto_0

    :cond_0
    const-string p0, "ns.lSharpenIntensity.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 437
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 440
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 438
    :cond_2
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a003d

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method private static getNumCores()I
    .locals 2

    .line 550
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/devices/system/cpu/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 551
    new-instance v1, Lcom/arcsoft/camera/ConfigManager$1CpuFilter;

    invoke-direct {v1}, Lcom/arcsoft/camera/ConfigManager$1CpuFilter;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    .line 552
    array-length v0, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 554
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x1

    return v0
.end method

.method public static getShotMode()I
    .locals 2

    .line 206
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v1, "com.shotmode"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 208
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0023

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    return v0

    .line 210
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static initConfig(Landroid/content/Context;)Z
    .locals 2

    .line 124
    sput-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    .line 126
    invoke-static {p0}, Lcom/arcsoft/camera/ConfigManager;->isAvilible(Landroid/content/Context;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 130
    :cond_0
    new-instance p0, Ljava/io/File;

    sget-object v1, Lcom/arcsoft/camera/ConfigManager;->CONFIG_FILE_PATH:Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 131
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    .line 135
    :cond_1
    :try_start_0
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->CONFIG_FILE_PATH:Ljava/lang/String;

    invoke-static {p0}, Lcom/arcsoft/camera/utils/FileUtil;->readFileToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 136
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    const-string v1, "\n"

    .line 139
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 140
    array-length v1, p0

    if-gtz v1, :cond_3

    goto :goto_1

    .line 144
    :cond_3
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_4

    .line 145
    aget-object v1, p0, v0

    invoke-static {v1}, Lcom/arcsoft/camera/ConfigManager;->parseLine(Ljava/lang/String;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 148
    :cond_4
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result p0

    if-nez p0, :cond_6

    .line 149
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_6

    .line 150
    invoke-interface {p0}, Ljava/util/Map;->clear()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :cond_5
    :goto_1
    return v0

    :catch_0
    move-exception p0

    .line 154
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_6
    :goto_2
    const/4 p0, 0x1

    return p0
.end method

.method private static isAvilible(Landroid/content/Context;)Z
    .locals 4

    .line 111
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    .line 112
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p0

    move v1, v0

    .line 113
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 114
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    const-string v3, "com.arcsoft.camera.debugtool"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 115
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "Debug tool is ok!"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 119
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Debug tool doesn\'t install!"

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return v0
.end method

.method public static isDebugMode()Z
    .locals 2

    .line 166
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v1, "com.bDebugMode"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 168
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050003

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0

    .line 170
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isDumpKpiLog()Z
    .locals 2

    .line 174
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v1, "com.bDumpKpiLog"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 176
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050005

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0

    .line 178
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isNeedCompareView()Z
    .locals 2

    .line 190
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v1, "com.bCompareView"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 192
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050002

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0

    .line 194
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isNeedDumpYUV()Z
    .locals 2

    .line 198
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    const-string v1, "com.bNeedDumpYUVImg"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 200
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050004

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0

    .line 202
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isPF42()Z
    .locals 2

    .line 585
    invoke-static {}, Lcom/arcsoft/camera/utils/ApiHelper;->getDeviceName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "36WC29NC56QX72E4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isPMKPreviewMode(Z)Z
    .locals 3

    .line 507
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz p0, :cond_0

    const-string p0, "pmk.bPreviewMode"

    goto :goto_0

    :cond_0
    const-string p0, "pmk.bPreviewMode.front"

    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_3

    .line 509
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->getDebugFeature()I

    move-result v0

    if-eq v0, v2, :cond_1

    goto :goto_2

    .line 512
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    return v2

    .line 510
    :cond_3
    :goto_2
    sget-object p0, Lcom/arcsoft/camera/ConfigManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050006

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private static parseLine(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 516
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 520
    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 521
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 522
    aget-object p0, p0, v2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :try_start_0
    const-string v3, "exposure.select"

    .line 525
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 526
    sget-object v3, Lcom/arcsoft/camera/ConfigManager;->mExposureMap:Ljava/util/Map;

    invoke-interface {v3, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 528
    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 529
    sget-object v3, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v3, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return v2

    :catch_0
    move-exception p0

    .line 532
    invoke-virtual {p0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    :cond_2
    :goto_1
    return v0
.end method

.method public static releaseConfig()V
    .locals 1

    .line 160
    sget-object v0, Lcom/arcsoft/camera/ConfigManager;->mMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 161
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    :cond_0
    return-void
.end method

.method public static setDisplayType(I)V
    .locals 0

    .line 593
    sput p0, Lcom/arcsoft/camera/ConfigManager;->displaySizeType:I

    return-void
.end method
