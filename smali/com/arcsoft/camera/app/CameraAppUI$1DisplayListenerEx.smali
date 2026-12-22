.class Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->initDisplayListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DisplayListenerEx"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;)V
    .locals 0

    .line 301
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .locals 0

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 3

    .line 307
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->access$300(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/app/AppController;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getAndroidContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result p1

    .line 308
    invoke-static {}, Lcom/arcsoft/camera/app/CameraAppUI;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDisplayChanged rotation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mLastRotation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v2}, Lcom/arcsoft/camera/app/CameraAppUI;->access$500(Lcom/arcsoft/camera/app/CameraAppUI;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 309
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$500(Lcom/arcsoft/camera/app/CameraAppUI;)I

    move-result v0

    sub-int v0, p1, v0

    add-int/lit16 v0, v0, 0x168

    rem-int/lit16 v0, v0, 0x168

    const/16 v1, 0xb4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/PreviewStatusListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/PreviewStatusListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->onPreviewFlipped()V

    .line 311
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->requestLayout()V

    .line 312
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$700(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/view/TextureView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/TextureView;->requestLayout()V

    .line 313
    invoke-static {}, Lcom/arcsoft/camera/app/CameraAppUI;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "onDisplayChanged done"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 315
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$1DisplayListenerEx;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->access$502(Lcom/arcsoft/camera/app/CameraAppUI;I)I

    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    return-void
.end method
