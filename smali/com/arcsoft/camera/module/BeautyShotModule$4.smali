.class Lcom/arcsoft/camera/module/BeautyShotModule$4;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;->onPreviewFrame([Ljava/nio/ByteBuffer;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

.field final synthetic val$height:I

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;II)V
    .locals 0

    .line 838
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$4;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iput p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$4;->val$width:I

    iput p3, p0, Lcom/arcsoft/camera/module/BeautyShotModule$4;->val$height:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 841
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$4;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    new-instance v1, Lcom/arcsoft/camera2/portability/Size;

    iget v2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$4;->val$width:I

    iget v3, p0, Lcom/arcsoft/camera/module/BeautyShotModule$4;->val$height:I

    invoke-direct {v1, v2, v3}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->updatePreviewSurfaceSize(Lcom/arcsoft/camera2/portability/Size;)V

    .line 842
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$4;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPreviewRatioChanged:Z

    return-void
.end method
