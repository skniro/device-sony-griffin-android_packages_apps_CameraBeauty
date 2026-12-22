.class Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;
.super Landroid/os/Handler;
.source "BeautyShotModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CaptureProcessHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/os/Looper;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    .line 86
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method private process(Landroid/media/Image;)V
    .locals 2

    .line 102
    sget-boolean v0, Lcom/arcsoft/camera/ArcGlobalDef;->ENABLE_CAPTURE_YUV_FORMAT_FOR_CAMERA2:Z

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->processCaptureYUVData(Landroid/media/Image;)[B

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 104
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mNamedImages:Lcom/arcsoft/camera/utils/NamedImages;

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/NamedImages;->getNextNameEntity()Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    move-result-object v0

    .line 105
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$000(Lcom/arcsoft/camera/module/BeautyShotModule;)Lcom/arcsoft/camera/exif/ExifInterface;

    move-result-object v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/arcsoft/camera/module/BeautyShotModule;->saveFinalPhoto([BLcom/arcsoft/camera/utils/NamedImages$NamedEntity;Lcom/arcsoft/camera/exif/ExifInterface;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 93
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_1

    .line 95
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/Image;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule$CaptureProcessHandler;->process(Landroid/media/Image;)V

    :cond_1
    return-void
.end method
