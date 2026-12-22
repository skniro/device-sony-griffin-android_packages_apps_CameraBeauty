.class Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward$1;
.super Ljava/lang/Object;
.source "CameraAgent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;->onCapabilitiesChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;)V
    .locals 0

    .line 629
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 632
    iget-object p0, p0, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward$1;->this$0:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;->access$500(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy$CameraCapabilitiesCbForward;)Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;

    move-result-object p0

    invoke-interface {p0}, Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;->onCapabilitiesChanged()V

    return-void
.end method
