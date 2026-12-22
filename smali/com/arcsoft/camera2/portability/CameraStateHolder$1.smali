.class Lcom/arcsoft/camera2/portability/CameraStateHolder$1;
.super Ljava/lang/Object;
.source "CameraStateHolder.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraStateHolder$ShotingConditionChecker;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraStateHolder;->waitForCameraStates(I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraStateHolder;

.field final synthetic val$states:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraStateHolder;I)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$1;->this$0:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    iput p2, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$1;->val$states:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuccess()Z
    .locals 2

    .line 90
    iget v0, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$1;->val$states:I

    iget-object v1, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$1;->this$0:Lcom/arcsoft/camera2/portability/CameraStateHolder;

    invoke-virtual {v1}, Lcom/arcsoft/camera2/portability/CameraStateHolder;->getCameraState()I

    move-result v1

    or-int/2addr v0, v1

    iget p0, p0, Lcom/arcsoft/camera2/portability/CameraStateHolder$1;->val$states:I

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
