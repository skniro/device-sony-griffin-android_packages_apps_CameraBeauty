.class public Lcom/arcsoft/camera/debug/DebugPropertyHelper;
.super Ljava/lang/Object;
.source "DebugPropertyHelper.java"


# static fields
.field private static final FORCE_ZSL_APP:Z = false

.field private static final OFF_VALUE:Ljava/lang/String; = "0"

.field private static final ON_VALUE:Ljava/lang/String; = "1"

.field private static final PROP_CAPTURE_DEBUG_UI:Ljava/lang/String; = "persist.camera.debug_ui"

.field private static final PROP_ENABLE_CAPTURE_MODULE:Ljava/lang/String; = "persist.camera.newcapture"

.field private static final PROP_ENABLE_ZSL:Ljava/lang/String; = "persist.camera.zsl"

.field private static final PROP_FRAME_LOG:Ljava/lang/String; = "persist.camera.frame_log"

.field private static final PROP_PREFIX:Ljava/lang/String; = "persist.camera"

.field private static final PROP_WRITE_CAPTURE_DATA:Ljava/lang/String; = "persist.camera.capture_write"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isCaptureModuleEnabled()Z
    .locals 1

    const-string v0, "persist.camera.newcapture"

    .line 60
    invoke-static {v0}, Lcom/arcsoft/camera/debug/DebugPropertyHelper;->isPropertyEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method private static isPropertyEnabled(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static isZslEnabled()Z
    .locals 1

    const-string v0, "persist.camera.zsl"

    .line 64
    invoke-static {v0}, Lcom/arcsoft/camera/debug/DebugPropertyHelper;->isPropertyEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method public static showCaptureDebugUI()Z
    .locals 1

    const-string v0, "persist.camera.debug_ui"

    .line 72
    invoke-static {v0}, Lcom/arcsoft/camera/debug/DebugPropertyHelper;->isPropertyEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static showFrameDebugLog()Z
    .locals 1

    const-string v0, "persist.camera.frame_log"

    .line 68
    invoke-static {v0}, Lcom/arcsoft/camera/debug/DebugPropertyHelper;->isPropertyEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static writeCaptureData()Z
    .locals 1

    const-string v0, "persist.camera.capture_write"

    .line 76
    invoke-static {v0}, Lcom/arcsoft/camera/debug/DebugPropertyHelper;->isPropertyEnabled(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
