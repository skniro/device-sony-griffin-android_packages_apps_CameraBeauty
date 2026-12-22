.class Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable$1;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;)V
    .locals 0

    .line 1116
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable$1;->this$1:Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1119
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable$1;->this$1:Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;

    iget-object v0, v0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1120
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable$1;->this$1:Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1ProcessRunnable;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->bringToFront()V

    :cond_0
    return-void
.end method
