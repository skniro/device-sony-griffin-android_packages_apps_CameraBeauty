.class Lcom/arcsoft/camera/module/PhotoModule$18;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule;->refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;

.field final synthetic val$bitmap:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 3996
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$18;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$18;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3999
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$18;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_0

    .line 4000
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$18;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$18;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI;->refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
