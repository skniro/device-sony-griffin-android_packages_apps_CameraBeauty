.class Lcom/arcsoft/camera/module/VideoModule$2;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAFMoveCallback;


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

    .line 181
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$2;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoFocusMoving(ZLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    return-void
.end method
