.class public interface abstract Lcom/arcsoft/camera/ui/PreviewStatusListener;
.super Ljava/lang/Object;
.source "PreviewStatusListener.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;,
        Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;
    }
.end annotation


# virtual methods
.method public abstract getGestureListener()Landroid/view/GestureDetector$OnGestureListener;
.end method

.method public abstract getTouchListener()Landroid/view/View$OnTouchListener;
.end method

.method public abstract onPreviewFlipped()V
.end method

.method public abstract onPreviewLayoutChanged(Landroid/view/View;IIIIIIII)V
.end method

.method public abstract shouldAutoAdjustBottomBar()Z
.end method

.method public abstract shouldAutoAdjustTransformMatrixOnLayout()Z
.end method
