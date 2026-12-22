.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraStateHolder;
.super Lcom/arcsoft/camera2/portability/CameraStateHolder;
.source "AndroidCameraAgentImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AndroidCameraStateHolder"
.end annotation


# static fields
.field public static final ARC_CAMERA_CAPTURING:I = 0x8

.field public static final ARC_CAMERA_FOCUSING:I = 0x10

.field public static final ARC_CAMERA_IDLE:I = 0x2

.field public static final ARC_CAMERA_UNLOCKED:I = 0x4

.field public static final ARC_CAMERA_UNOPENED:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    .line 1287
    invoke-direct {p0, v0}, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$AndroidCameraStateHolder;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 1291
    invoke-direct {p0, p1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;-><init>(I)V

    return-void
.end method
