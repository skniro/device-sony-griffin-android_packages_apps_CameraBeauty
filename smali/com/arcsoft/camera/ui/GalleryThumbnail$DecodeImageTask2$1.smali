.class Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2$1;
.super Ljava/lang/Object;
.source "GalleryThumbnail.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2$1;->this$1:Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;

    iput-object p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2$1;->this$1:Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;

    iget-object v0, v0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;->this$0:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->updateGalleryThumbnail(Landroid/graphics/Bitmap;)V

    return-void
.end method
