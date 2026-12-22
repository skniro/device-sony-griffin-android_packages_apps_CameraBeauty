.class public interface abstract Lcom/arcsoft/camera/PhotoController;
.super Ljava/lang/Object;
.source "PhotoController.java"

# interfaces
.implements Lcom/arcsoft/camera/ShutterButtonCallback$OnShutterButtonListener;


# static fields
.field public static final STATE_FOCUSING:I = 0x2

.field public static final STATE_IDLE:I = 0x1

.field public static final STATE_PREVIEW_STOPPED:I = 0x0

.field public static final STATE_SNAPSHOT_IN_PROGRESS:I = 0x3

.field public static final STATE_SWITCHING_CAMERA:I = 0x4


# virtual methods
.method public abstract cancelAutoFocus()V
.end method

.method public abstract getCameraState()I
.end method

.method public abstract isCameraIdle()Z
.end method

.method public abstract isImageCaptureIntent()Z
.end method

.method public abstract onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)V
.end method

.method public abstract onIntentCaptureCancelled()V
.end method

.method public abstract onIntentCaptureDone()V
.end method

.method public abstract onLongPress(Ljava/lang/Object;II)V
.end method

.method public abstract onPreviewUIDestroyed()V
.end method

.method public abstract onPreviewUIReady()V
.end method

.method public abstract onSingleTapUp(Landroid/view/View;II)V
.end method

.method public abstract onTouch(Landroid/view/View;Landroid/view/MotionEvent;Z)Z
.end method

.method public abstract onZoomChanged(F)V
.end method

.method public abstract onZoomStarted()V
.end method

.method public abstract stopPreview()V
.end method

.method public abstract updateCameraOrientation()V
.end method

.method public abstract updatePreviewAspectRatio(F)V
.end method
