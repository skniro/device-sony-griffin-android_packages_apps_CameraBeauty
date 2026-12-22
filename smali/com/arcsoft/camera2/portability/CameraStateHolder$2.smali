.class Lcom/arcsoft/camera2/portability/CameraStateHolder$2;
.super Ljava/lang/Object;
.source "CameraStateHolder.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraStateHolder$ShotingConditionChecker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraStateHolder;->waitToAvoidStates(I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraStateHolder;

.field final synthetic val$cameraStates:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraStateHolder;I)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$2;->this$0:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$2;->val$cameraStates:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess()Z
    .locals 1

    .line 107
    iget v0, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$2;->val$cameraStates:I

    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$2;->this$0:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result p0

    and-int/2addr p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
