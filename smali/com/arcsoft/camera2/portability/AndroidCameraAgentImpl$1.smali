.class Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$1;
.super Ljava/lang/Object;
.source "AndroidCameraAgentImpl.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraExceptionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl$1;->this$0:Lcom/arcsoft/camera2/portability/AndroidCameraAgentImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraException(Ljava/lang/RuntimeException;)V
    .locals 0

    .line 52
    throw p1
.end method
