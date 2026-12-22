.class public Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StartPreviewForwardCallback"
.end annotation


# instance fields
.field private final mCallbackHandler:Landroid/os/Handler;

.field private final mStartPreviewCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    .line 31
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->mStartPreviewCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->mStartPreviewCallback:Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;

    return-object p0
.end method

.method public static getInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onPreviewStarted()V
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback$1;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$StartPreviewForwardCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
