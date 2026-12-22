.class public Lcom/arcsoft/camera/utils/ApiHelper;
.super Ljava/lang/Object;
.source "ApiHelper.java"


# static fields
.field public static final AT_LEAST_16:Z

.field public static final PARAM_HAS_ANNOUNCE_FOR_ACCESSIBILITY:Z

.field public static final PARAM_HAS_APP_GALLERY:Z

.field public static final PARAM_HAS_AUTO_FOCUS_MOVE_CALLBACK:Z

.field public static final PARAM_HAS_CAMERA_HDR:Z

.field public static final PARAM_HAS_CAMERA_HDR_PLUS:Z

.field public static final PARAM_HAS_DISPLAY_LISTENER:Z

.field public static final PARAM_HAS_HIDEYBARS:Z

.field public static final PARAM_HAS_MEDIA_ACTION_SOUND:Z

.field public static final PARAM_HAS_MEDIA_COLUMNS_WIDTH_AND_HEIGHT:Z

.field public static final PARAM_HAS_ORIENTATION_LOCK:Z

.field public static final PARAM_HAS_ROBOTO_MEDIUM_FONT:Z

.field public static final PARAM_HAS_ROTATION_ANIMATION:Z

.field public static final PARAM_HAS_SET_BEAM_PUSH_URIS:Z

.field public static final PARAM_HAS_SURFACE_TEXTURE_RECORDING:Z

.field public static final PARAM_IS_NEXUS_4:Z

.field public static final PARAM_IS_NEXUS_5:Z

.field public static final PARAM_IS_NEXUS_6:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->AT_LEAST_16:Z

    .line 10
    invoke-static {}, Lcom/arcsoft/camera/utils/ApiHelper;->isKitKatOrHigher()Z

    move-result v0

    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_CAMERA_HDR_PLUS:Z

    .line 11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x11

    if-lt v0, v4, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_CAMERA_HDR:Z

    .line 12
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v4, v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v3

    :goto_2
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_DISPLAY_LISTENER:Z

    .line 13
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x12

    if-gt v4, v0, :cond_3

    move v0, v2

    goto :goto_3

    :cond_3
    move v0, v3

    :goto_3
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_ORIENTATION_LOCK:Z

    .line 14
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v4, v0, :cond_4

    move v0, v2

    goto :goto_4

    :cond_4
    move v0, v3

    :goto_4
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_ROTATION_ANIMATION:Z

    .line 15
    invoke-static {}, Lcom/arcsoft/camera/utils/ApiHelper;->isKitKatOrHigher()Z

    move-result v0

    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_HIDEYBARS:Z

    .line 17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0xf

    if-lt v0, v4, :cond_5

    move v0, v2

    goto :goto_5

    :cond_5
    move v0, v3

    :goto_5
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_APP_GALLERY:Z

    .line 18
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_6

    move v0, v2

    goto :goto_6

    :cond_6
    move v0, v3

    :goto_6
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_SURFACE_TEXTURE_RECORDING:Z

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_7

    move v0, v2

    goto :goto_7

    :cond_7
    move v0, v3

    :goto_7
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_ROBOTO_MEDIUM_FONT:Z

    .line 20
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_8

    move v0, v2

    goto :goto_8

    :cond_8
    move v0, v3

    :goto_8
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_ANNOUNCE_FOR_ACCESSIBILITY:Z

    .line 21
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_9

    move v0, v2

    goto :goto_9

    :cond_9
    move v0, v3

    :goto_9
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_AUTO_FOCUS_MOVE_CALLBACK:Z

    .line 22
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v1, v0, :cond_a

    move v0, v2

    goto :goto_a

    :cond_a
    move v0, v3

    :goto_a
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_MEDIA_COLUMNS_WIDTH_AND_HEIGHT:Z

    .line 23
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_b

    move v0, v2

    goto :goto_b

    :cond_b
    move v0, v3

    :goto_b
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_SET_BEAM_PUSH_URIS:Z

    .line 24
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_c

    move v0, v2

    goto :goto_c

    :cond_c
    move v0, v3

    :goto_c
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_MEDIA_ACTION_SOUND:Z

    .line 26
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "motorola"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    const-string v1, "shamu"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    move v0, v2

    goto :goto_d

    :cond_d
    move v0, v3

    :goto_d
    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_IS_NEXUS_6:Z

    .line 27
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "LGE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    const-string v1, "hammerhead"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_e

    :cond_e
    move v2, v3

    :goto_e
    sput-boolean v2, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_IS_NEXUS_5:Z

    .line 28
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    const-string v1, "mako"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_IS_NEXUS_4:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDeviceName()Ljava/lang/String;
    .locals 1

    .line 51
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public static getIntFieldIfExists(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;I)I"
        }
    .end annotation

    .line 38
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    .line 39
    invoke-virtual {p0, p2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 41
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return p3
.end method

.method public static getManufacturer()Ljava/lang/String;
    .locals 1

    .line 55
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    return-object v0
.end method

.method public static isKitKatOrHigher()Z
    .locals 2

    .line 47
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-ge v0, v1, :cond_1

    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v1, "KeyLimePie"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static isLOrHigher()Z
    .locals 2

    .line 33
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_1

    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v1, "L"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
