.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

.field final synthetic val$rtEx:Ljava/lang/RuntimeException;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;Ljava/lang/RuntimeException;)V
    .locals 0

    .line 787
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler;

    iput-object p2, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1;->val$rtEx:Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 790
    invoke-static {}, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl;->access$1300()Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$Camera2Handler$1;->val$rtEx:Ljava/lang/RuntimeException;

    invoke-interface {v0, p0}, Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;->onCameraException(Ljava/lang/RuntimeException;)V

    return-void
.end method
