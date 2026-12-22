.class final Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;
.super Ljava/lang/Object;
.source "AutoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/AutoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "AutoShotJpegPictureCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/AutoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/AutoModule;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/AutoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 35
    iget-object p1, p0, Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/AutoModule;

    iget-boolean p1, p1, Lcom/arcsoft/camera/module/AutoModule;->mPaused:Z

    if-eqz p1, :cond_0

    return-void

    .line 40
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/AutoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/AutoModule;->setupPreview()V

    return-void
.end method

.method public onPictureTaken([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
    .locals 0

    .line 27
    invoke-static {}, Lcom/arcsoft/camera/module/AutoModule;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p2

    const-string p3, "onPictureTaken"

    invoke-static {p2, p3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 28
    invoke-static {p1}, Lcom/arcsoft/camera/Exif;->getExif([B)Lcom/arcsoft/camera/exif/ExifInterface;

    move-result-object p2

    .line 29
    iget-object p3, p0, Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/AutoModule;

    iget-object p3, p3, Lcom/arcsoft/camera/module/AutoModule;->mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

    invoke-virtual {p3}, Lcom/arcsoft/camera/utils/NamedImages;->getNextNameEntity()Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    move-result-object p3

    .line 30
    iget-object p0, p0, Lcom/arcsoft/camera/module/AutoModule$AutoShotJpegPictureCallback;->this$0:Lcom/arcsoft/camera/module/AutoModule;

    invoke-virtual {p0, p1, p3, p2}, Lcom/arcsoft/camera/module/AutoModule;->saveFinalPhoto([BLcom/arcsoft/camera/utils/NamedImages$NamedEntity;Lcom/arcsoft/camera/exif/ExifInterface;)V

    return-void
.end method
