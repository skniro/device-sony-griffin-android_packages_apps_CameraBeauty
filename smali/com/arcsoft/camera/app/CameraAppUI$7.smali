.class Lcom/arcsoft/camera/app/CameraAppUI$7;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->enableGlSurfaceView(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;)V
    .locals 0

    .line 1006
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$7;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1009
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$7;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1100(Lcom/arcsoft/camera/app/CameraAppUI;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$7;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 1010
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$7;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object p0

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setVisibility(I)V

    :cond_0
    return-void
.end method
