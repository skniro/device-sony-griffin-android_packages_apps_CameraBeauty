.class public interface abstract Lcom/arcsoft/camera/FocusOverlayManager$MyListener;
.super Ljava/lang/Object;
.source "FocusOverlayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/FocusOverlayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MyListener"
.end annotation


# virtual methods
.method public abstract autoFocus()V
.end method

.method public abstract cancelAutoFocus()V
.end method

.method public abstract capture()Z
.end method

.method public abstract captureReturnShowUI()V
.end method

.method public abstract getFocusMode()Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
.end method

.method public abstract setFocusParam()V
.end method

.method public abstract startFaceDetection()V
.end method

.method public abstract stopFaceDetection()V
.end method
