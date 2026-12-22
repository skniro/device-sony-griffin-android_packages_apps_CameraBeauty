.class public interface abstract Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;
.super Ljava/lang/Object;
.source "FacialAdaptor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/facial/FacialAdaptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "IFacialAdaptorCallback"
.end annotation


# virtual methods
.method public abstract enablePreviewCallback(ZLcom/arcsoft/camera/module/PreviewCallBack;)V
.end method

.method public abstract onFaceResultCallback(Lcom/arcsoft/camera/engine/def/MFaceResult;)V
.end method
