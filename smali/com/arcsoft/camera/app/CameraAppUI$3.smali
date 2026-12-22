.class Lcom/arcsoft/camera/app/CameraAppUI$3;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->prepareModuleUI()V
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

    .line 501
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$3;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$3;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 505
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$3;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/utils/StreamPreviewGL;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setPreviewArea(Landroid/graphics/RectF;)V

    :cond_0
    return-void
.end method
