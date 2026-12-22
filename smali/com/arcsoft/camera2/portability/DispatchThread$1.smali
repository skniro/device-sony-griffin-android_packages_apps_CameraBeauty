.class Lcom/arcsoft/camera2/portability/DispatchThread$1;
.super Ljava/lang/Object;
.source "DispatchThread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/DispatchThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/DispatchThread;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/DispatchThread;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/DispatchThread$1;->this$0:Lcom/arcsoft/camera2/portability/DispatchThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/arcsoft/camera2/portability/DispatchThread$1;->this$0:Lcom/arcsoft/camera2/portability/DispatchThread;

    invoke-static {v0}, Lcom/arcsoft/camera2/portability/DispatchThread;->access$000(Lcom/arcsoft/camera2/portability/DispatchThread;)[B

    move-result-object v0

    monitor-enter v0

    .line 154
    :try_start_0
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/DispatchThread$1;->this$0:Lcom/arcsoft/camera2/portability/DispatchThread;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/DispatchThread;->access$000(Lcom/arcsoft/camera2/portability/DispatchThread;)[B

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 155
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
