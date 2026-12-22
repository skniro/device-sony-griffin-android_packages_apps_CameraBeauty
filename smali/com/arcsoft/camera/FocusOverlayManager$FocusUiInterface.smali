.class public interface abstract Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;
.super Ljava/lang/Object;
.source "FocusOverlayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/FocusOverlayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FocusUiInterface"
.end annotation


# virtual methods
.method public abstract clearFocus()V
.end method

.method public abstract hasFaces()Z
.end method

.method public abstract onFocusFailed()V
.end method

.method public abstract onFocusStarted()V
.end method

.method public abstract onFocusSucceeded()V
.end method

.method public abstract pauseFaceDetection()V
.end method

.method public abstract resumeFaceDetection()V
.end method

.method public abstract setFocusPosition(IIZ)V
.end method

.method public abstract setFocusPosition(IIZII)V
.end method

.method public abstract setPassiveFocusSuccess(Z)V
.end method

.method public abstract showDebugMsg(Ljava/lang/String;)V
.end method
