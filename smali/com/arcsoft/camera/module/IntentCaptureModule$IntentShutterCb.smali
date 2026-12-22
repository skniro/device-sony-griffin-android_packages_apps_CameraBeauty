.class final Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;
.super Ljava/lang/Object;
.source "IntentCaptureModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraShutterCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/IntentCaptureModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "IntentShutterCb"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/module/IntentCaptureModule;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShutter(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 4

    .line 181
    iget-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterCbTime:J

    .line 182
    iget-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-wide v0, p1, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterCbTime:J

    iget-object v2, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-wide v2, v2, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCaptureStartTime:J

    sub-long/2addr v0, v2

    iput-wide v0, p1, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterLag:J

    .line 183
    invoke-static {}, Lcom/arcsoft/camera/module/IntentCaptureModule;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mShutterLag = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-wide v1, v1, Lcom/arcsoft/camera/module/IntentCaptureModule;->mShutterLag:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 184
    iget-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-static {p1}, Lcom/arcsoft/camera/module/IntentCaptureModule;->access$100(Lcom/arcsoft/camera/module/IntentCaptureModule;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 185
    iget-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/IntentCaptureModule;->onReviewStart()V

    .line 186
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/arcsoft/camera/module/IntentCaptureModule;->access$102(Lcom/arcsoft/camera/module/IntentCaptureModule;Z)Z

    goto :goto_0

    .line 188
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$IntentShutterCb;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/module/IntentCaptureModule;->access$202(Lcom/arcsoft/camera/module/IntentCaptureModule;Z)Z

    :goto_0
    return-void
.end method
