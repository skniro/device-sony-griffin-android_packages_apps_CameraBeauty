.class public interface abstract Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;
.super Ljava/lang/Object;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IndicatorStateCallback"
.end annotation


# virtual methods
.method public abstract onBatteryChanged(I)V
.end method

.method public abstract onGPSViewChanged(I)V
.end method

.method public abstract onMemoryInsufficient(JZ)V
.end method

.method public abstract onThermalChanged(I)V
.end method

.method public abstract onThumbnailError()V
.end method
