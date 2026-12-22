.class final Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraPictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PostViewPictureCb"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 1294
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Lcom/arcsoft/camera/module/PhotoModule$1;)V
    .locals 0

    .line 1294
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$PostViewPictureCb;-><init>(Lcom/arcsoft/camera/module/PhotoModule;)V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    return-void
.end method

.method public onPictureTaken([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;Landroid/media/Image;)V
    .locals 0

    return-void
.end method
