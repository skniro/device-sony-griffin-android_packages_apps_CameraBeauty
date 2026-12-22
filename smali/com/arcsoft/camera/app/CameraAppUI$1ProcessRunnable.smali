.class Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->onRenderNotify()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ProcessRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;)V
    .locals 0

    .line 1111
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1114
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1100(Lcom/arcsoft/camera/app/CameraAppUI;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1115
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setVisibility(I)V

    .line 1116
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$700(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/view/TextureView;

    move-result-object v0

    new-instance v1, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable$1;-><init>(Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
