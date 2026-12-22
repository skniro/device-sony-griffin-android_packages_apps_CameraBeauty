.class abstract Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "CaptureAvailableListener"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 2285
    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$1;)V
    .locals 0

    .line 2285
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$CaptureAvailableListener;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getExposures()[I
.end method
