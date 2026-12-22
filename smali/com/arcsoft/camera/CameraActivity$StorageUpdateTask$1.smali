.class Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;)V
    .locals 0

    .line 1019
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;->this$1:Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1023
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;->this$1:Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;

    iget-object v0, v0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    iget-object v1, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;->this$1:Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;

    iget-object v1, v1, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v1}, Lcom/arcsoft/camera/CameraActivity;->access$800(Lcom/arcsoft/camera/CameraActivity;)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/arcsoft/camera/CameraActivity;->access$900(Lcom/arcsoft/camera/CameraActivity;J)V

    .line 1024
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;->this$1:Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;

    invoke-static {v0}, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->access$1000(Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;)Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask$1;->this$1:Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;

    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$StorageUpdateTask;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p0}, Lcom/arcsoft/camera/CameraActivity;->access$800(Lcom/arcsoft/camera/CameraActivity;)J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/arcsoft/camera/CameraActivity$OnStorageUpdateDoneListener;->onStorageUpdateDone(J)V

    return-void
.end method
