.class Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->onAutoPreview([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;[B)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iput-object p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 145
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$900(Lcom/arcsoft/camera/module/BeautyShotModule;)Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->val$data:[B

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget v4, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewWidth:I

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget v5, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewHeight:I

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    .line 146
    invoke-static {v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$400(Lcom/arcsoft/camera/module/BeautyShotModule;)I

    move-result v7

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$500(Lcom/arcsoft/camera/module/BeautyShotModule;)I

    move-result v8

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$600(Lcom/arcsoft/camera/module/BeautyShotModule;)I

    move-result v9

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$700(Lcom/arcsoft/camera/module/BeautyShotModule;)I

    move-result v10

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$800(Lcom/arcsoft/camera/module/BeautyShotModule;)F

    move-result v11

    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-boolean v12, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    const/16 v6, 0x802

    .line 145
    invoke-virtual/range {v2 .. v12}, Lcom/arcsoft/BeautyPicSelfie/BeautyShotEngine;->PreviewProcess([BIIIIIIIFZ)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$302(Lcom/arcsoft/camera/module/BeautyShotModule;[B)[B

    .line 150
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraArcSettings:Lcom/arcsoft/camera2/portability/CameraSettings;

    invoke-virtual {v0}, Lcom/arcsoft/camera2/portability/CameraSettings;->getCurrentPreviewSize()Lcom/arcsoft/camera2/portability/Size;

    move-result-object v0

    .line 151
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-boolean v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mbCaptureMirror:Z

    if-eqz v1, :cond_0

    .line 152
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v2, v2, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v2}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$300(Lcom/arcsoft/camera/module/BeautyShotModule;)[B

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v3, v3, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mJpegRotation:I

    .line 153
    invoke-virtual {v3, p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->getMirrorOrientation(I)I

    move-result p0

    .line 152
    invoke-static {v2, v0, p0}, Lcom/arcsoft/camera/utils/BitmapUtil;->getThumbnail([BLcom/arcsoft/camera2/portability/Size;I)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 155
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v1, v1, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object v2, v2, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {v2}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$300(Lcom/arcsoft/camera/module/BeautyShotModule;)[B

    move-result-object v2

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mJpegRotation:I

    invoke-static {v2, v0, p0}, Lcom/arcsoft/camera/utils/BitmapUtil;->getThumbnail([BLcom/arcsoft/camera2/portability/Size;I)Landroid/graphics/Bitmap;

    move-result-object p0

    iput-object p0, v1, Lcom/arcsoft/camera/module/BeautyShotModule;->mExifThumbnail:Landroid/graphics/Bitmap;

    :goto_0
    return-void
.end method
