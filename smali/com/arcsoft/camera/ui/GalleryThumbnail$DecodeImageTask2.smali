.class Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;
.super Ljava/lang/Object;
.source "GalleryThumbnail.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/GalleryThumbnail;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodeImageTask2"
.end annotation


# instance fields
.field final mLatestDateModified:J

.field final mUiHandler:Landroid/os/Handler;

.field mediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

.field final synthetic this$0:Lcom/arcsoft/camera/ui/GalleryThumbnail;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/ui/GalleryThumbnail;Landroid/os/Handler;JLcom/arcsoft/camera/systemmgr/MediaUriManager;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->this$0:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    iput-object p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->mUiHandler:Landroid/os/Handler;

    .line 139
    iput-wide p3, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->mLatestDateModified:J

    .line 140
    iput-object p5, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->mediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 145
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->this$0:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->access$000(Lcom/arcsoft/camera/ui/GalleryThumbnail;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-wide v5, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->mLatestDateModified:J

    iget-object v7, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->mediaUriManager:Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->this$0:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->access$000(Lcom/arcsoft/camera/ui/GalleryThumbnail;)Landroid/content/Context;

    move-result-object v8

    const/16 v2, 0xf0

    const/16 v3, 0xb4

    const/4 v4, 0x0

    invoke-static/range {v1 .. v8}, Lcom/arcsoft/camera/systemmgr/MediaManager;->getLastestThumbnail(Landroid/content/ContentResolver;IIZJLcom/arcsoft/camera/systemmgr/MediaUriManager;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 147
    iget-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->mUiHandler:Landroid/os/Handler;

    if-eqz v1, :cond_0

    .line 148
    new-instance v2, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2$1;

    invoke-direct {v2, p0, v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2$1;-><init>(Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
