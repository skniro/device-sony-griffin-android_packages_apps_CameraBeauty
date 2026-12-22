.class Lcom/arcsoft/camera/module/IntentCaptureModule$1;
.super Ljava/lang/Object;
.source "IntentCaptureModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/IntentCaptureModule;->onReviewStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/IntentCaptureModule;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$1;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$1;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    if-eqz v0, :cond_0

    .line 237
    iget-object v0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$1;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->hideTopBar()V

    .line 238
    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule$1;->this$0:Lcom/arcsoft/camera/module/IntentCaptureModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/IntentCaptureModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->transitionToIntentReviewLayout()V

    :cond_0
    return-void
.end method
