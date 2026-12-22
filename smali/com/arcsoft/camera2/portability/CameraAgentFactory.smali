.class public Lcom/arcsoft/camera2/portability/CameraAgentFactory;
.super Ljava/lang/Object;
.source "CameraAgentFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final PROP_API_LEVEL_OVERRIDE_API1:Ljava/lang/String; = "1"

.field private static final PROP_API_LEVEL_OVERRIDE_API2:Ljava/lang/String; = "2"

.field private static final PROP_API_LEVEL_OVERRIDE_DEFAULT:Ljava/lang/String; = "0"

.field private static final PROP_API_LEVEL_OVERRIDE_KEY:Ljava/lang/String; = "camera2.portability.force_api"

.field private static final PROP_API_LEVEL_OVERRIDE_VALUE:Ljava/lang/String; = "0"

.field private static final PROP_FIRST_SDK_WITH_API_2:I = 0x15


# instance fields
.field private sArcAndroidCamera2Agent:Lcom/arcsoft/camera2/portability/CameraAgent;

.field private sArcAndroidCamera2AgentClientCount:I

.field private sArcAndroidCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

.field private sArcAndroidCameraAgentClientCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CamAgntFact"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static highestSupportedApi()Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;
    .locals 2

    .line 47
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_1

    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v1, "L"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    return-object v0

    .line 48
    :cond_1
    :goto_0
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_2:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    return-object v0
.end method

.method public static validateApiChoice(Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;
    .locals 1

    if-nez p0, :cond_0

    .line 65
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "null API level request, so assuming AUTO"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 66
    sget-object p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->AUTO:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    .line 68
    :cond_0
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->AUTO:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    if-ne p0, v0, :cond_1

    .line 69
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->highestSupportedApi()Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public declared-synchronized getAndroidCameraAgent(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)Lcom/arcsoft/camera2/portability/CameraAgent;
    .locals 2

    monitor-enter p0

    .line 92
    :try_start_0
    invoke-static {p2}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->validateApiChoice(Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    move-result-object p2

    .line 94
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    const/4 v1, 0x1

    if-ne p2, v0, :cond_1

    .line 95
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    if-nez p1, :cond_0

    .line 96
    new-instance p1, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-direct {p1}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    .line 97
    iput v1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgentClientCount:I

    goto :goto_0

    .line 99
    :cond_0
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgentClientCount:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgentClientCount:I

    .line 101
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 103
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->highestSupportedApi()Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    move-result-object p2

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    if-eq p2, v0, :cond_3

    .line 107
    iget-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2Agent:Lcom/arcsoft/camera2/portability/CameraAgent;

    if-nez p2, :cond_2

    .line 108
    new-instance p2, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;

    invoke-direct {p2, p1}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2Agent:Lcom/arcsoft/camera2/portability/CameraAgent;

    .line 109
    iput v1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2AgentClientCount:I

    goto :goto_1

    .line 111
    :cond_2
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2AgentClientCount:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2AgentClientCount:I

    .line 113
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2Agent:Lcom/arcsoft/camera2/portability/CameraAgent;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 104
    :cond_3
    :try_start_2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Camera API_2 unavailable on this device"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized recycle(Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)V
    .locals 2

    monitor-enter p0

    .line 127
    :try_start_0
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->validateApiChoice(Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;)Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    move-result-object p1

    .line 129
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 130
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgentClientCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgentClientCount:I

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    if-eqz p1, :cond_1

    .line 131
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent;->recycle()V

    .line 132
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCameraAgent:Lcom/arcsoft/camera2/portability/CameraAgent;

    goto :goto_0

    .line 135
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->highestSupportedApi()Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    move-result-object p1

    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    if-eq p1, v0, :cond_2

    .line 139
    iget p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2AgentClientCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2AgentClientCount:I

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2Agent:Lcom/arcsoft/camera2/portability/CameraAgent;

    if-eqz p1, :cond_1

    .line 140
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraAgent;->recycle()V

    .line 141
    iput-object v1, p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory;->sArcAndroidCamera2Agent:Lcom/arcsoft/camera2/portability/CameraAgent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 136
    :cond_2
    :try_start_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Camera API_2 unavailable on this device"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
