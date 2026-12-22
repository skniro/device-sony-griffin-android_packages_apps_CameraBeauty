.class Lcom/arcsoft/camera/module/VideoModule$3;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$3;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoFocus(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 1

    .line 192
    iget-object p2, p0, Lcom/arcsoft/camera/module/VideoModule$3;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-boolean p2, p2, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez p2, :cond_0

    .line 193
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$3;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mFocusOverlayManager:Lcom/arcsoft/camera/FocusOverlayManager;

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->onAutoFocus(ZZZ)V

    :cond_0
    return-void
.end method
