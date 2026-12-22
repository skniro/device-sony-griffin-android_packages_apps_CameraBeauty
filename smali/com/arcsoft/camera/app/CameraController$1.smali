.class Lcom/arcsoft/camera/app/CameraController$1;
.super Ljava/lang/Object;
.source "CameraController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraController;->checkAndOpenCamera(Landroid/content/Context;Lcom/arcsoft/camera2/portability/CameraAgent;ILandroid/os/Handler;Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cameraId:I

.field final synthetic val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;I)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraController$1;->val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    iput p2, p0, Lcom/arcsoft/camera/app/CameraController$1;->val$cameraId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraController$1;->val$cb:Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;

    iget p0, p0, Lcom/arcsoft/camera/app/CameraController$1;->val$cameraId:I

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraOpenCallback;->onCameraDisabled(I)V

    return-void
.end method
