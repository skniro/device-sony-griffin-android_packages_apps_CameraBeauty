.class Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StorageUpdateTask"
.end annotation


# instance fields
.field private bGallery:Z

.field private final mCallback:Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;

.field final synthetic this$0:Lcom/arcsoft/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/CameraActivity;Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;)V
    .locals 0

    .line 1000
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1001
    iput-object p2, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->mCallback:Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;

    const/4 p1, 0x0

    .line 1002
    iput-boolean p1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->bGallery:Z

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/CameraActivity;Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;Z)V
    .locals 0

    .line 1005
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1006
    iput-object p2, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->mCallback:Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;

    .line 1007
    iput-boolean p3, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->bGallery:Z

    return-void
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;)Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;
    .locals 0

    .line 995
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->mCallback:Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1012
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v0}, Lcom/arcsoft/camera/CameraActivity;->access$700(Lcom/arcsoft/camera/CameraActivity;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1013
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {}, Lcom/arcsoft/camera/Storage;->getAvailableSpace()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/arcsoft/camera/CameraActivity;->access$802(Lcom/arcsoft/camera/CameraActivity;J)J

    .line 1014
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v1}, Lcom/arcsoft/camera/CameraActivity;->access$100(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1015
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v1}, Lcom/arcsoft/camera/CameraActivity;->access$100(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v2}, Lcom/arcsoft/camera/CameraActivity;->access$800(Lcom/arcsoft/camera/CameraActivity;)J

    move-result-wide v2

    iget-boolean v4, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->bGallery:Z

    invoke-interface {v1, v2, v3, v4}, Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;->onMemoryInsufficient(JZ)V

    .line 1018
    :cond_0
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->mCallback:Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v1}, Lcom/arcsoft/camera/CameraActivity;->access$400(Lcom/arcsoft/camera/CameraActivity;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1019
    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v1}, Lcom/arcsoft/camera/CameraActivity;->access$1100(Lcom/arcsoft/camera/CameraActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;

    invoke-direct {v2, p0}, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;-><init>(Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;)V

    const-wide/16 v3, 0xc8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1028
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p0}, Lcom/arcsoft/camera/CameraActivity;->access$1200(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string v1, "ignoring storage callback after activity pause"

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1030
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
