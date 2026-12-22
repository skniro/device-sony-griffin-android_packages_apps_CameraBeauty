.class Lcom/arcsoft/camera/module/VideoModule$7;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/VideoModule;->startPreview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 883
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$7;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewStarted()V
    .locals 0

    .line 886
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$7;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onVideoPreviewStarted()V

    return-void
.end method
