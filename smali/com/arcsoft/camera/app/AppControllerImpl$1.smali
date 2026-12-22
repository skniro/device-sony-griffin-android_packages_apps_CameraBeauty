.class Lcom/arcsoft/camera/app/AppControllerImpl$1;
.super Ljava/lang/Object;
.source "AppControllerImpl.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/AppControllerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/AppControllerImpl;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$1;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraException(Ljava/lang/RuntimeException;)V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/arcsoft/camera/app/AppControllerImpl$1;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$000(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Camera Exception"

    invoke-static {v0, v1, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 101
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl$1;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$100(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/CameraActivity;

    move-result-object p0

    const p1, 0x7f10008c

    invoke-static {p0, p1}, Lcom/arcsoft/camera/utils/CameraUtils;->showErrorAndFinish(Landroid/app/Activity;I)V

    return-void
.end method
