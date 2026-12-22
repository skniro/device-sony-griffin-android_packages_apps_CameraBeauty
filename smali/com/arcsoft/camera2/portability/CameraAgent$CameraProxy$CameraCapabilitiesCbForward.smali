.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CameraCapabilitiesCbForward"
.end annotation


# instance fields
.field private final mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V
    .locals 0

    .line 621
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 622
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;->mHandler:Landroid/os/Handler;

    .line 623
    iput-object p2, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;->mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    return-void
.end method

.method static synthetic access$500(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;
    .locals 0

    .line 610
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;->mCameraCapabilitiesCb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    return-object p0
.end method

.method public static getNewInstance(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;
    .locals 1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 616
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onCapabilitiesChanged()V
    .locals 2

    .line 628
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 629
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward$1;-><init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
