.class Lcom/arcsoft/camera/module/PhotoModule$13;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraStartPreviewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule;->startPreview()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 2517
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$13;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewStarted()V
    .locals 1

    .line 2520
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$13;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mFocusMgr:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onPreviewStarted()V

    .line 2521
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$13;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {v0}, Lcom/arcsoft/camera/module/PhotoModule;->onPreviewStarted()V

    .line 2522
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$13;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mSnapshotOnIdle:Z

    if-eqz v0, :cond_0

    .line 2523
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$13;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mMyHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$13;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mDoSnapRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
