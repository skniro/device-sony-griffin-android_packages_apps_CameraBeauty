.class public interface abstract Lcom/arcsoft/camera/app/OrientationManager;
.super Ljava/lang/Object;
.source "OrientationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;
    }
.end annotation


# static fields
.field public static final ORIENTATION_UNKNOWN:I = -0x1


# virtual methods
.method public abstract addOnOrientationChangeListener(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V
.end method

.method public abstract getDisplayRotation()I
.end method

.method public abstract isOrientationLocked()Z
.end method

.method public abstract lockOrientation()V
.end method

.method public abstract removeOnOrientationChangeListener(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V
.end method

.method public abstract unlockOrientation()V
.end method
