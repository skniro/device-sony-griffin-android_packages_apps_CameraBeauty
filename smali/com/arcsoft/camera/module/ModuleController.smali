.class public interface abstract Lcom/arcsoft/camera/module/ModuleController;
.super Ljava/lang/Object;
.source "ModuleController.java"

# interfaces
.implements Lcom/arcsoft/camera/ShutterButtonCallback$OnShutterButtonListener;


# virtual methods
.method public abstract getHardwareSpec()Lcom/arcsoft/camera/hardware/HardwareSpec;
.end method

.method public abstract getToolBarSpec()Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;
.end method

.method public abstract hardResetSettings(Lcom/arcsoft/camera/settings/SettingsManager;)V
.end method

.method public abstract init()V
.end method

.method public abstract onActivityResult(IILandroid/content/Intent;)V
.end method

.method public abstract onBackPressed()Z
.end method

.method public abstract onCameraAvailable(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
.end method

.method public abstract onCloseCamera()V
.end method

.method public abstract onLayoutOrientationChanged(Z)V
.end method

.method public abstract onOrientationChanged(I)V
.end method

.method public abstract pause()V
.end method

.method public abstract resume()V
.end method

.method public abstract unInit()V
.end method
