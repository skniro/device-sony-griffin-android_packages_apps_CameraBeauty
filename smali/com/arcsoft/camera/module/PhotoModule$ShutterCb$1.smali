.class Lcom/arcsoft/camera/module/PhotoModule$ShutterCb$1;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->onShutter(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;)V
    .locals 0

    .line 1133
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1136
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$2800(Lcom/arcsoft/camera/module/PhotoModule;)V

    return-void
.end method
