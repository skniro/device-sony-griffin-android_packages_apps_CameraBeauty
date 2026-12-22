.class final Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "JpegPictureCallback"
.end annotation


# instance fields
.field mLocation:Landroid/location/Location;

.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/module/VideoModule;Landroid/location/Location;)V
    .locals 0

    .line 1819
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1820
    iput-object p2, p0, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;->mLocation:Landroid/location/Location;

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    return-void
.end method

.method public onPictureTaken([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
    .locals 1

    .line 1825
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p2

    const-string p3, "Video snapshot taken."

    invoke-static {p2, p3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const-string p2, "snapShot"

    .line 1826
    invoke-static {p2}, Lcom/arcsoft/camera/utils/BenchmarkUtil;->stop(Ljava/lang/String;)J

    .line 1827
    iget-object p2, p0, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    const/4 p3, 0x0

    iput-boolean p3, p2, Lcom/arcsoft/camera/module/VideoModule;->mSnapshotInProgress:Z

    .line 1828
    iget-object p2, p0, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p2, p2, Lcom/arcsoft/camera/module/VideoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->setShutterButtonEnabled(Z)V

    .line 1829
    iget-object p2, p0, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p2, p3}, Lcom/arcsoft/camera/module/VideoModule;->showVideoSnapshotUI(Z)V

    .line 1830
    iget-object p2, p0, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$JpegPictureCallback;->mLocation:Landroid/location/Location;

    invoke-static {p2, p1, p0}, Lcom/arcsoft/camera/module/VideoModule;->access$800(Lcom/arcsoft/camera/module/VideoModule;[BLandroid/location/Location;)V

    return-void
.end method
