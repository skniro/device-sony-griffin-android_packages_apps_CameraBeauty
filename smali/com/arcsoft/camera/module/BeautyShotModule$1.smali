.class Lcom/arcsoft/camera/module/BeautyShotModule$1;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;->processCaptureYUVData(Landroid/media/Image;)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

.field final synthetic val$autoPreviewBmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 358
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$1;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iput-object p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$1;->val$autoPreviewBmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 361
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$1;->val$autoPreviewBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$1;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x1

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$1;->val$autoPreviewBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, p0}, Lcom/arcsoft/camera/PhotoUI;->updateIntentReview(ZLandroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
