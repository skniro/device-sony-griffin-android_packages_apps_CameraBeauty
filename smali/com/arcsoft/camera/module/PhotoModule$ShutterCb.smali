.class final Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "ShutterCb"
.end annotation


# instance fields
.field private final mNeedsAnimation:Z

.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Z)V
    .locals 0

    .line 1142
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1143
    iput-boolean p2, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->mNeedsAnimation:Z

    return-void
.end method


# virtual methods
.method public onShutter(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 4

    .line 1129
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/arcsoft/camera/module/PhotoModule;->mShutterCbTime:J

    .line 1130
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-wide v0, p1, Lcom/arcsoft/camera/module/PhotoModule;->mShutterCbTime:J

    iget-object v2, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-wide v2, v2, Lcom/arcsoft/camera/module/PhotoModule;->mCaptureStartTime:J

    sub-long/2addr v0, v2

    iput-wide v0, p1, Lcom/arcsoft/camera/module/PhotoModule;->mShutterLag:J

    .line 1131
    invoke-static {}, Lcom/arcsoft/camera/module/PhotoModule;->access$400()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mShutterLag = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-wide v1, v1, Lcom/arcsoft/camera/module/PhotoModule;->mShutterLag:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 1132
    iget-boolean p1, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->mNeedsAnimation:Z

    if-eqz p1, :cond_0

    .line 1133
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    new-instance v0, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/module/PhotoModule$ShutterCb$1;-><init>(Lcom/arcsoft/camera/module/PhotoModule$ShutterCb;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
