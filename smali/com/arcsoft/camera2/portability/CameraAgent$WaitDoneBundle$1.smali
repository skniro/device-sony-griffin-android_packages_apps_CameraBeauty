.class Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle$1;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;)V
    .locals 0

    .line 803
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 806
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    iget-object v0, v0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mWaitLock:Ljava/lang/Object;

    monitor-enter v0

    .line 807
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$WaitDoneBundle;->mWaitLock:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 808
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
